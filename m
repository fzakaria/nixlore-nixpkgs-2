From: "gekoke" <gekoke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwg-displays: add optional Hyprland dependencies
Date: Mon, 21 Aug 2023 14:40:31 +0000
Message-ID: <248228.rc1300209737@nixpkgs.nixlore.dev>
In-Reply-To: <248228.rc1300191689@nixpkgs.nixlore.dev>
References: <248228@nixpkgs.nixlore.dev> <248228.rc1300191689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248228#discussion_r1300209737
X-GitHub-Login: gekoke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nwg-displays/default.nix b/pkgs/applications/misc/nwg-displays/default.nix
> @@ -38,6 +40,8 @@ python310Packages.buildPythonApplication rec {
>      python310Packages.gst-python
>      python310Packages.i3ipc
>      python310Packages.pygobject3
> +  ] ++ lib.optional hyprlandSupport [

I actually intended to use `lib.optionals` initially but got them confused :D 
I did notice the mistake afterwards, but didn't bother changing since it passed the review.

Somewhat counter-intuitively, [this actually works](https://github.com/NixOS/nixpkgs/commit/bbb813279055ee2563054d839ff7a2ee696a9ce7#r39015214). Of course, it's not very semantically clear.
