From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.MechanicalSoup: fix alias
Date: Wed, 02 Jun 2021 21:57:02 +0000
Message-ID: <125426.patch.ca97ae96f4a6@nixpkgs.nixlore.dev>
In-Reply-To: <125426@nixpkgs.nixlore.dev>
References: <125426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125426/commits/ca97ae96f4a651dd21a96d990ce1aedf1b4f0943
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mechanicalsoup/default.nix | 3 +++
 pkgs/top-level/python-aliases.nix                          | 2 +-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mechanicalsoup/default.nix b/pkgs/development/python-modules/mechanicalsoup/default.nix
index 3bf1acb182c6..5f11d5cc9e85 100644
--- a/pkgs/development/python-modules/mechanicalsoup/default.nix
+++ b/pkgs/development/python-modules/mechanicalsoup/default.nix
@@ -1,6 +1,7 @@
 { lib
 , beautifulsoup4
 , buildPythonPackage
+, pythonAtLeast
 , fetchFromGitHub
 , lxml
 , pytest-httpbin
@@ -14,6 +15,8 @@ buildPythonPackage rec {
   pname = "mechanicalsoup";
   version = "1.1.0";
 
+  disabled = ! pythonAtLeast "3.6";
+
   src = fetchFromGitHub {
     owner = "MechanicalSoup";
     repo = "MechanicalSoup";
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index a4dba6a38772..dbbe5ca57f10 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -36,5 +36,5 @@ mapAliases ({
   smart_open = smart-open; # added 2021-03-14
   google_api_python_client = google-api-python-client; # added 2021-03-19
   googleapis_common_protos = googleapis-common-protos; # added 2021-03-19
-  mechanicalsoup = MechanicalSoup;  # added 2021-06-01
+  MechanicalSoup = mechanicalsoup;  # added 2021-06-01
 })
