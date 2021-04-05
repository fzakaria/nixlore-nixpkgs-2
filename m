From: "Richard Larocque" <richard.larocque@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vouch-proxy: init at 0.23.1
Date: Mon, 05 Apr 2021 17:51:46 +0000
Message-ID: <118615.patch.6a0969542dbb@nixpkgs.nixlore.dev>
In-Reply-To: <118615@nixpkgs.nixlore.dev>
References: <118615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118615/commits/6a0969542dbb769fa672ea580b1b6eea4d50e7ad
X-GitHub-Login: richardlarocque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Initializes a package for vouch-proxy.  Its developers describe it as
"an SSO and OAuth / OIDC login solution for Nginx using the auth_request
module".

Upstream project is here: https://github.com/vouch/vouch-proxy.
---
 pkgs/servers/vouch-proxy/default.nix | 39 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/servers/vouch-proxy/default.nix

diff --git a/pkgs/servers/vouch-proxy/default.nix b/pkgs/servers/vouch-proxy/default.nix
new file mode 100644
index 000000000000..b30dda9baf66
--- /dev/null
+++ b/pkgs/servers/vouch-proxy/default.nix
@@ -0,0 +1,39 @@
+{ pkgs, ... }:
+
+pkgs.buildGoModule rec {
+  pname = "vouch-proxy";
+  version = "0.23.1";
+
+  nativeBuildInputs = [ pkgs.makeWrapper ];
+
+  src = pkgs.fetchFromGitHub {
+    owner = "vouch";
+    repo = "vouch-proxy";
+    rev = "v0.23.1";
+    sha256 = "00nraynyscaxns3c6lpwq7pscflhj87yzy6474biqbp04qyn3m36";
+  };
+
+  vendorSha256 = "1yiagqg0x6n8mail0zz4400bpjvz49kbncm5km2nhapx6znzvghm";
+
+  doCheck = false;
+
+  # Vouch-proxy expects these static files to be either in the same directory as
+  # the root or in the directory pointed to by `VOUCH_ROOT`.  We choose to put the
+  # static files in the immutable nix store and set the env var accordingly.
+  #
+  # Note that `VOUCH_ROOT` is also used as the base path for the JWT secret
+  # file, which vouch-proxy will try to autogenerate if it's not otherwise
+  # configured.  Now that we've made `VOUCH_ROOT` immutable that will fail.
+  #
+  # You must set `VOUCH_JWT_SECRET` or the equivalent YAML config to avoid
+  # trouble.
+  postInstall = ''
+    cp -r static/ templates/ $out
+    wrapProgram "$out/bin/vouch-proxy" --set VOUCH_ROOT "$out"
+  '';
+
+  meta = with pkgs.lib; {
+    description = "Vouch-proxy is an SSO and OAuth / OIDC login solution for Nginx using the auth_request module";
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 250b58b749cd..31caa6d1c071 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27503,6 +27503,8 @@ in
     inherit (gst_all_1) gstreamer gst-plugins-base gst-plugins-good gst-plugins-bad gst-plugins-ugly;
   };
 
+  vouch-proxy = callPackage ../servers/vouch-proxy { };
+
   vttest = callPackage ../tools/misc/vttest { };
 
   wacomtablet = libsForQt514.callPackage ../tools/misc/wacomtablet { };
