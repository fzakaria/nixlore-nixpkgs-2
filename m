From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oil: 0.12.9 -> 0.14.0
Date: Sat, 28 Jan 2023 13:19:14 +0000
Message-ID: <212891.rc1089731294@nixpkgs.nixlore.dev>
In-Reply-To: <212891.patch.5eb7be85665f@nixpkgs.nixlore.dev>
References: <212891@nixpkgs.nixlore.dev> <212891.patch.5eb7be85665f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212891#discussion_r1089731294
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/oil/default.nix b/pkgs/shells/oil/default.nix
> @@ -1,16 +1,24 @@
> [...]
> -    hash = "sha256-HY/SZiVOfOrA69gGxEp+qdRnuTJ72XveAk9Xp45zcf8=";
> +    hash = "sha256-ZrT2vHfbc0S9Q9e9lDiyptfSC3CIiQs8Co9FODil7oY=";
>    };
>  
>    postPatch = ''
>      patchShebangs build
> +    # TODO: workaround for https://github.com/oilshell/oil/issues/1467
> +    #       check for removability on updates :)

Feels weird to have comments inside the multi-line strings, besides, it affects the derivation hash. Wouldn't it be good to move them before `postPatch`?

(non-blocking code-styling-related comment)
