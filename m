From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tools/graphics: replace name with pname&version
Date: Thu, 12 Aug 2021 23:52:10 +0000
Message-ID: <133649.rc688156163@nixpkgs.nixlore.dev>
In-Reply-To: <133649.rc688120981@nixpkgs.nixlore.dev>
References: <133649@nixpkgs.nixlore.dev> <133649.rc688120981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133649#discussion_r688156163
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/escrotum/default.nix b/pkgs/tools/graphics/escrotum/default.nix
> @@ -2,7 +2,8 @@
>  }:
>  
>  with python2Packages; buildPythonApplication {
> -  name = "escrotum-2019-06-10";
> +  pname = "escrotum";
> +  version = "unstable-2019-06-10";

I’m not sure what I am suggesting :slightly_smiling_face: 

Ideally, I would append `-unstable` to `pname` (because it _is_ a part of package name as far as Nix is concerned).

However, if pname/version are used for repology, then adding `-unstable` to `pname` would create a mismatch between nixpkgs name and the rest of distros.

Grepping through nixpkgs, it looks like adding “unstable” to the version is more common, so it’s probably fine to leave it as is. I’ll mark this conversation as resolved. Sorry for the false alarm
