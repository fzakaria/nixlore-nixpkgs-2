From: "Madahin" <nico99999@hotmail.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tt-rss-plugin-fever: Init at 2.2.0
Date: Wed, 09 Dec 2020 21:53:24 +0000
Message-ID: <106493.patch.a74567154a8f@nixpkgs.nixlore.dev>
In-Reply-To: <106493@nixpkgs.nixlore.dev>
References: <106493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106493/commits/a74567154a8f83f15ea6735b79f4e8741fae53a5
X-GitHub-Login: Madahin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/tt-rss/plugin-fever/default.nix | 30 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  1 +
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/servers/tt-rss/plugin-fever/default.nix

diff --git a/pkgs/servers/tt-rss/plugin-fever/default.nix b/pkgs/servers/tt-rss/plugin-fever/default.nix
new file mode 100644
index 000000000000..a3273c37e26f
--- /dev/null
+++ b/pkgs/servers/tt-rss/plugin-fever/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchFromGitHub, ... }: stdenv.mkDerivation rec {
+  pname = "tt-rss-plugin-fever";
+  version = "2.2.0";
+
+  src = fetchFromGitHub {
+    owner = "DigitalDJ";
+    repo = "tinytinyrss-fever-plugin";
+    rev = "${version}";
+    #sha256 = "0bylgm9w8rxgrgsh2zrq2wsjy3ff1mz09ad5zmv7pn547cldhqv6";
+    sha256 = "000ys6r6a90x1v6fjyb86b0aab6j7g2d29w8d5sccyv895m4x8r1";
+  };
+
+  installPhase = ''
+    mkdir -p $out/fever
+    cp *.php $out/fever
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Allows Fever compatible RSS clients to use Tiny Tiny RSS";
+    longDescription = ''
+    This is an open source plugin for Tiny Tiny RSS which simulates the Fever API.
+    This allows Fever compatible RSS clients to use Tiny Tiny RSS.
+    end-point URL is https://example.com/tt-rss/plugins.local/fever/
+    '';
+    license = licenses.gpl3;
+    homepage = "https://github.com/DigitalDJ/tinytinyrss-fever-plugin";
+    maintainers = with maintainers; [ madahin ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 512ba7617d6b..e1f2b6a6e1fb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17693,6 +17693,7 @@ in
   tt-rss-plugin-ff-instagram = callPackage ../servers/tt-rss/plugin-ff-instagram { };
   tt-rss-plugin-tumblr-gdpr = callPackage ../servers/tt-rss/plugin-tumblr-gdpr { };
   tt-rss-plugin-auth-ldap = callPackage ../servers/tt-rss/plugin-auth-ldap { };
+  tt-rss-plugin-fever = callPackage ../servers/tt-rss/plugin-fever { };
   tt-rss-theme-feedly = callPackage ../servers/tt-rss/theme-feedly { };
 
   rss-bridge = callPackage ../servers/web-apps/rss-bridge { };
