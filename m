From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dog-dns: init at unstable-2021-10-07
Date: Thu, 13 Jan 2022 23:25:41 +0000
Message-ID: <154954.patch.21c4b7e8be1e@nixpkgs.nixlore.dev>
In-Reply-To: <154954@nixpkgs.nixlore.dev>
References: <154954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154954/commits/21c4b7e8be1ee4b00c382d1446f37478e5fce12c
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically a DNS lookup tool like `dig(1)`, but with a nicer, colorful
CLI interface[1].

I decided against using the latest stable release v0.1.0[2] and go for
`master` instead as it contains some useful fixes such as support for
underscores - useful for e.g. `_domainkey`-TXT records[3] - or
parser-issues for TCP responses[4].

Please note that I named it `pkgs.dog-dns` on purpose as it'd otherwise
collide with `pkgs.dog`, a `cat(1)` replacement[5], even though it seems
somewhat unmaintained. For that reason I decided to keep calling the
executable inside the package `dog`.

[1] https://dns.lookup.dog/ / https://github.com/ogham/dog
[2] https://github.com/ogham/dog/releases/tag/v0.1.0
[3] https://github.com/ogham/dog/commit/8bccd7536f0dfd4d3949175a8c652d833124be6c
[4] https://github.com/ogham/dog/commit/0094d7b6f6713c2e2293ce18c6cf1c611767a47b
[5] https://lwn.net/Articles/421072/
---
 pkgs/tools/networking/dog-dns/default.nix | 40 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/tools/networking/dog-dns/default.nix

diff --git a/pkgs/tools/networking/dog-dns/default.nix b/pkgs/tools/networking/dog-dns/default.nix
new file mode 100644
index 000000000000..19048059aae5
--- /dev/null
+++ b/pkgs/tools/networking/dog-dns/default.nix
@@ -0,0 +1,40 @@
+{ rustPlatform, fetchFromGitHub, lib, openssl, pkg-config, just, pandoc, installShellFiles }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "dog-dns";
+  version = "unstable-2021-10-07";
+
+  src = fetchFromGitHub {
+    owner = "ogham";
+    repo = "dog";
+    rev = "721440b12ef01a812abe5dc6ced69af6e221fad5";
+    sha256 = "sha256-y3T0vXg7631FZ4bzcbQjz3Buui/DFxh9LG8BZWwynp0=";
+  };
+
+  cargoSha256 = "sha256-3SiTA9MQ73laaURKWi+w30aH845iFiUCBS0t/UZe5jg=";
+
+  outputs = [ "out" "man" ];
+
+  nativeBuildInputs = [ pkg-config just pandoc installShellFiles ];
+  buildInputs = [ openssl ];
+
+  postBuild = ''
+    just man
+  '';
+
+  postInstall = ''
+    installManPage ./target/man/*.1
+
+    for sh in bash zsh fish; do
+      installShellCompletion --cmd dog ./completions/dog."$sh"
+    done
+  '';
+
+  meta = with lib; {
+    description = "A command-line DNS client";
+    homepage = "https://github.com/ogham/dog";
+    license = licenses.eupl12;
+    maintainers = with maintainers; [ ma27 ];
+    mainProgram = "dog";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9d3647092382..2892fdac35ac 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20864,6 +20864,8 @@ with pkgs;
   dnsutils = bind.dnsutils;
   dig = bind.dnsutils;
 
+  dog-dns = callPackage ../tools/networking/dog-dns { };
+
   inherit (callPackages ../servers/bird { })
     bird bird6 bird2;
 
