From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update math classes
Date: Fri, 09 Jul 2021 15:56:20 +0000
Message-ID: <129766.rc667053511@nixpkgs.nixlore.dev>
In-Reply-To: <129766.patch.fdfbe8691fd7@nixpkgs.nixlore.dev>
References: <129766@nixpkgs.nixlore.dev> <129766.patch.fdfbe8691fd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129766#discussion_r667053511
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/math-classes/default.nix b/pkgs/development/coq-modules/math-classes/default.nix
> @@ -4,8 +4,10 @@ with lib; mkCoqDerivation {
>  
>    pname = "math-classes";
>    inherit version;
> -  defaultVersion = if versions.range "8.6" "8.12" coq.coq-version then "8.12.0" else null;
> +  defaultVersion = if versions.range "8.11" "8.13" coq.coq-version then "8.13.0" else
> +                   if versions.range "8.6"  "8.10" coq.coq-version then "8.12.0" else null;

Note that you could also write this with a switch like this:

```suggestion
  defaultVersion = with versions; switch coq.coq-version [
    { case = range "8.11" "8.13"; out = "8.13.0"; }
    { case = range "8.6"  "8.10"; out = "8.12.0"; }
  ] null;
```

Up to you as the two mean the same thing.
