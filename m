From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Sun, 31 Oct 2021 19:27:04 +0000
Message-ID: <144029.patch.005a4a1704f3@nixpkgs.nixlore.dev>
In-Reply-To: <144029@nixpkgs.nixlore.dev>
References: <144029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144029/commits/005a4a1704f3a975ee579052421716aa818f0f7f
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/tinyssh/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/networking/tinyssh/default.nix b/pkgs/tools/networking/tinyssh/default.nix
index b0bcda7a6163..9bfa8aa3ab53 100644
--- a/pkgs/tools/networking/tinyssh/default.nix
+++ b/pkgs/tools/networking/tinyssh/default.nix
@@ -3,17 +3,21 @@
 stdenv.mkDerivation rec {
   pname = "tinyssh";
   version = "20210601";
+
   src = fetchFromGitHub {
     owner = "janmojzis";
     repo = "tinyssh";
     rev = version;
     sha256 = "sha256-+THoPiD6dW5ZuiQmmLckOJGyjhzdF3qF0DgC51zjGY8=";
   };
+
   preConfigure = ''
     echo /bin       > conf-bin
     echo /share/man > conf-man
   '';
+
   DESTDIR = placeholder "out";
+
   meta = with lib; {
     description = "minimalistic SSH server";
     homepage = "https://tinyssh.org";
