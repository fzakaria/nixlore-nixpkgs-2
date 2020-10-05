From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix compiling and linking the php plugin in uwsgi
Date: Mon, 05 Oct 2020 15:34:42 +0000
Message-ID: <97536.c703710975@nixpkgs.nixlore.dev>
In-Reply-To: <97536@nixpkgs.nixlore.dev>
References: <97536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97536#issuecomment-703710975
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

btw, I have this change in my tree too. not sure if I should add it to this PR, or to open a new one:

```
Date:   Thu Sep 10 21:03:19 2020 +0200

    use systemd.lib if it exists or just systemd

diff --git a/pkgs/servers/uwsgi/default.nix b/pkgs/servers/uwsgi/default.nix
index 043b788673b..9ede8249f1c 100644
--- a/pkgs/servers/uwsgi/default.nix
+++ b/pkgs/servers/uwsgi/default.nix
@@ -71,7 +71,8 @@ stdenv.mkDerivation rec {
 
   buildInputs =  [ jansson pcre ]
               ++ lib.optional withPAM pam
-              ++ lib.optional withSystemd systemd
+              ++ lib.optional withSystemd (lib.getLib systemd)
+              ++ lib.optional withSystemd (lib.getDev systemd)
               ++ lib.concatMap (x: x.inputs) needed
               ;
 
```
