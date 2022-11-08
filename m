From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nitter: patch source version/rev/url into about
Date: Tue, 08 Nov 2022 15:16:15 +0000
Message-ID: <200098.rc1016764982@nixpkgs.nixlore.dev>
In-Reply-To: <200098.rc1016223342@nixpkgs.nixlore.dev>
References: <200098@nixpkgs.nixlore.dev> <200098.rc1016223342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200098#discussion_r1016764982
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nitter/nitter-version.patch b/pkgs/servers/nitter/nitter-version.patch
> @@ -0,0 +1,17 @@
> [...]
> +--- a/src/views/about.nim
> ++++ b/src/views/about.nim
> +@@ -3,10 +3,8 @@ import os, strformat
> + import karax/[karaxdsl, vdom]
> + 
> + const
> +-  date = staticExec("git show -s --format=\"%cd\" --date=format:\"%Y.%m.%d\"")
> +-  hash = staticExec("git show -s --format=\"%h\"")

I wanted to also patch `link`, so that it would handle more cases where the `src` was overridden. Since each variable is thus just used once, thought that I might as well inline them into the `version` line.

(In the end the difference is `-4 +2` vs `-3 +3` :shrug:)
