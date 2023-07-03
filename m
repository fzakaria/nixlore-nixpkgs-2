From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprkeys: init at 1.0.3
Date: Mon, 03 Jul 2023 01:41:47 +0000
Message-ID: <241201.patch.37716c97b69d@nixpkgs.nixlore.dev>
In-Reply-To: <241201@nixpkgs.nixlore.dev>
References: <241201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241201/commits/37716c97b69d795290ee8e06a08c298b91793493
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprkeys/package.nix | 44 ++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/hy/hyprkeys/package.nix

diff --git a/pkgs/by-name/hy/hyprkeys/package.nix b/pkgs/by-name/hy/hyprkeys/package.nix
new file mode 100644
index 000000000000..e4ae721ed5e1
--- /dev/null
+++ b/pkgs/by-name/hy/hyprkeys/package.nix
@@ -0,0 +1,44 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, installShellFiles
+}:
+
+buildGoModule rec {
+  pname = "hyprkeys";
+  version = "1.0.3";
+
+  src = fetchFromGitHub {
+    owner = "hyprland-community";
+    repo = "Hyprkeys";
+    rev = "v${version}";
+    hash = "sha256-u2NTSth9gminIEcbxgGm/2HHyzuwf/YPNQV4VzR14Kk=";
+  };
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=v${version}"
+  ];
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  vendorHash = "sha256-JFvC9V0xS8SZSdLsOtpyTrFzXjYAOaPQaJHdcnJzK3s=";
+
+  postInstall = ''
+    installShellCompletion --cmd hyprkeys \
+      --bash <($out/bin/hyprkeys completion bash) \
+      --fish <($out/bin/hyprkeys completion fish) \
+      --zsh <($out/bin/hyprkeys completion zsh)
+  '';
+
+  meta = with lib; {
+    description = "A simple, scriptable keybind retrieval utility for Hyprland";
+    homepage = "https://github.com/hyprland-community/Hyprkeys";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ NotAShelf donovanglover ];
+    mainProgram = "hyprkeys";
+  };
+}
