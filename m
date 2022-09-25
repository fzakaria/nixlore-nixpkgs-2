From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Sun, 25 Sep 2022 16:42:58 +0000
Message-ID: <177272.rc979430240@nixpkgs.nixlore.dev>
In-Reply-To: <177272.rc979083392@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.rc979083392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r979430240
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -241,12 +338,10 @@ let
> [...]
>      let
> -      remediationMsg = (builtins.getAttr reason remediation) attrs;
>        msg = if inHydra then "Warning while evaluating ${getName attrs}: «${reason}»: ${errormsg}"
> -        else "Package ${getName attrs} in ${pos_str meta} ${errormsg}, continuing anyway."
> -             + (if remediationMsg != "" then "\n${remediationMsg}" else "");
> -      isEnabled = lib.findFirst (x: x == reason) null showWarnings;
> -    in if isEnabled != null then builtins.trace msg true else true;
> +        else "Package ${getName attrs} in ${pos_str meta} ${errormsg}, continuing anyway.";

Cannot do it here because the argument is an attribute set, and I can't guarantee to not break anything …
