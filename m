From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Fri, 23 Sep 2022 21:46:36 +0000
Message-ID: <177272.rc979083392@nixpkgs.nixlore.dev>
In-Reply-To: <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r979083392
X-GitHub-Login: mweinelt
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

```suggestion
        else "Package ${getName pkg} in ${pos_str meta} ${errormsg}, continuing anyway.";
```
