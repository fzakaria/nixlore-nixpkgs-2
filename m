From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] fetchPythonRequirements: do not set phases
Date: Sat, 01 May 2021 19:25:07 +0000
Message-ID: <121425.patch.147d9a50ffe5@nixpkgs.nixlore.dev>
In-Reply-To: <121425@nixpkgs.nixlore.dev>
References: <121425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121425/commits/147d9a50ffe51e7fa1b853001c17d23079926ad1
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/fetch-python-requirements.nix         | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/fetch-python-requirements.nix b/pkgs/development/interpreters/python/fetch-python-requirements.nix
index e6a3d3fca974..715cd919300e 100644
--- a/pkgs/development/interpreters/python/fetch-python-requirements.nix
+++ b/pkgs/development/interpreters/python/fetch-python-requirements.nix
@@ -106,7 +106,9 @@ let
 
         nativeBuildInputs = with python3.pkgs; [ pythonWithMitmproxy pythonPip curl cacert ];
 
-        phases = [ "buildPhase" ];
+        dontUnpack = true;
+        dontInstall = true;
+        dontFixup = true;
 
         buildPhase = ''
           # the script.py will read this date
