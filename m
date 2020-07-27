From: "fomichevmi" <59839128+fomichevmi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texlive: new mirror with upstream revisions
Date: Mon, 27 Jul 2020 12:06:09 +0000
Message-ID: <93968.patch.19cc9d93146a@nixpkgs.nixlore.dev>
In-Reply-To: <93968@nixpkgs.nixlore.dev>
References: <93968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93968/commits/19cc9d93146a6d7b0eb97bea6d24bb098979eacf
X-GitHub-Login: fomichevmi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Provided mirrors do not contain revisions used by upstream. As a result we have a lot 404 error and long time waiting during i/o operations.
---
 pkgs/tools/typesetting/tex/texlive/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
index 29c07408e7e1..b556545e0d72 100644
--- a/pkgs/tools/typesetting/tex/texlive/default.nix
+++ b/pkgs/tools/typesetting/tex/texlive/default.nix
@@ -110,6 +110,8 @@ let
       # should be switching to the tlnet-final versions
       # (https://tug.org/historic/).
       urlPrefixes = args.urlPrefixes or [
+        # revisions are used by upstream
+        "https://ftp.heanet.ie/mirrors/ctan.org/tex/systems/texlive/tlnet/archive"
         # tlnet-final snapshot
         "http://ftp.math.utah.edu/pub/tex/historic/systems/texlive/2019/tlnet-final/archive"
         "ftp://tug.org/texlive/historic/2019/tlnet-final/archive"
