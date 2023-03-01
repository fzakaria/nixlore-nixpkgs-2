From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.dde-daemon: init at 5.14.122
Date: Wed, 01 Mar 2023 10:17:33 +0000
Message-ID: <217806.rc1121470420@nixpkgs.nixlore.dev>
In-Reply-To: <217806.rc1118006293@nixpkgs.nixlore.dev>
References: <217806@nixpkgs.nixlore.dev> <217806.rc1118006293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217806#discussion_r1121470420
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/default.nix b/pkgs/desktops/deepin/default.nix
> @@ -12,6 +12,47 @@ let
> [...]
> +
> +    getPatchFrom = commonRp:
> +      let
> +        rpstr = s1: s2: " --replace \"${s1}\" \"${s2}\"";
> +        # rpstr "t1" "t2" => " --replace \"t1\" \"t2\""
> +        rpstrL = l: if lib.length l == 2 then rpstr (lib.head l) (lib.last l) else (throw "input must be a list of 2 string: [ s1 s2 ]");
> +        # rpstrL [ "t1" "t2" ] => rpstr "t1" "t2"
> +        rpfile = filePath: replaceLists:

We should use the variant that is more readable here.
