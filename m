From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] mitmproxy: 5.1.1 -> 5.3.0 (backport)
Date: Fri, 02 Apr 2021 16:25:49 +0000
Message-ID: <118337.patch.7d57790bc12e@nixpkgs.nixlore.dev>
In-Reply-To: <118337@nixpkgs.nixlore.dev>
References: <118337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118337/commits/7d57790bc12edaa8cbb76c38b28b59535492864e
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This ports the changes to `mitmproxy` to 20.09 from

* 9c6c7acf2218dc38009a5e630bb7ce1034b93318
* fccb704f87b1faaae56413564f4ca5227734a3bc

This is not cherry-picked on purpose since
0e5657498d9606a85e776d9c90f9ecd0321435a6 (`mitmproxy: convert to
python3Packages`) would have to be backported as well.

Rationale for backport: the package doesn't build anymore with openssl
>1.1.1g[1]. On 20.09 is openssl-1.1.1i to fix CVE-2020-1971[2].

[1] https://github.com/NixOS/nixpkgs/issues/103992
[2] https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2020-1971
---
 pkgs/tools/networking/mitmproxy/default.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/networking/mitmproxy/default.nix b/pkgs/tools/networking/mitmproxy/default.nix
index b9d873fad6af..9075df36da86 100644
--- a/pkgs/tools/networking/mitmproxy/default.nix
+++ b/pkgs/tools/networking/mitmproxy/default.nix
@@ -4,28 +4,25 @@ with python3Packages;
 
 buildPythonPackage rec {
   pname = "mitmproxy";
-  version = "5.1.1";
+  version = "5.3.0";
 
   src = fetchFromGitHub {
     owner  = pname;
     repo   = pname;
     rev    = "v${version}";
-    sha256 = "1lirlckpvd3c6s6q3p32w4k4yfna5mlgr1x9g39lhzzq0sdiz3lk";
+    sha256 = "sha256-Wfan1sx0o6cDIihUo05MQ1d7M6fcHfpPJEFnrXt3xxM=";
   };
 
   postPatch = ''
     # remove dependency constraints
-    sed 's/>=\([0-9]\.\?\)\+\( \?, \?<\([0-9]\.\?\)\+\)\?//' -i setup.py
+    sed 's/>=\([0-9]\.\?\)\+\( \?, \?<\([0-9]\.\?\)\+\)\?\( \?, \?!=\([0-9]\.\?\)\+\)\?//' -i setup.py
   '';
 
   doCheck = (!stdenv.isDarwin);
 
-  # examples.complex.xss_scanner doesn't import correctly with pytest5
   checkPhase = ''
     export HOME=$(mktemp -d)
-    export LC_CTYPE=en_US.UTF-8
-    pytest --ignore test/examples \
-      -k 'not test_find_unclaimed_URLs and not test_tcp'
+    pytest -k 'not test_get_version' # expects a Git repository
   '';
 
   propagatedBuildInputs = [
@@ -36,7 +33,8 @@ buildPythonPackage rec {
     passlib protobuf publicsuffix2 pyasn1
     pycparser pyopenssl pyparsing pyperclip
     ruamel_yaml setuptools six sortedcontainers
-    tornado urwid werkzeug wsproto zstandard
+    tornado urwid werkzeug wsproto zstandard asgiref
+    msgpack
   ];
 
   checkInputs = [
