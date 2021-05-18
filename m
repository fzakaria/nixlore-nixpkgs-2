From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Prefer `pname` and `version` in `mkDerivation`s instead of `name`
Date: Tue, 18 May 2021 09:13:58 +0000
Message-ID: <123438.rc634195572@nixpkgs.nixlore.dev>
In-Reply-To: <123438.patch.9cc647302c89@nixpkgs.nixlore.dev>
References: <123438@nixpkgs.nixlore.dev> <123438.patch.9cc647302c89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123438#discussion_r634195572
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/dotnet-packages.nix b/pkgs/top-level/dotnet-packages.nix
> @@ -847,12 +847,11 @@ let self = dotnetPackages // overrides; dotnetPackages = with self; {
> [...]
> +    pname = "NDesk.Options";
>      version = "0.2.1";
> -    name = "${baseName}-${version}";
>  
>      src = fetchurl {
> -      name = "${baseName}-${version}.tar.gz";
> +      name = "${pname}-${version}.tar.gz";
>        url = "http://www.ndesk.org/archive/ndesk-options/ndesk-options-0.2.1.tar.gz";

```suggestion
      url = "http://www.ndesk.org/archive/ndesk-options/ndesk-options-${version}.tar.gz";
```
