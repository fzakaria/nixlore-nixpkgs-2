From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volatility: 2.6 -> 2.6.1
Date: Fri, 27 Nov 2020 10:22:45 +0000
Message-ID: <100776.rc531510323@nixpkgs.nixlore.dev>
In-Reply-To: <100776.patch.82928271dc56@nixpkgs.nixlore.dev>
References: <100776@nixpkgs.nixlore.dev> <100776.patch.82928271dc56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100776#discussion_r531510323
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/volatility/default.nix b/pkgs/tools/security/volatility/default.nix
> @@ -1,12 +1,17 @@
> [...]
> -pythonPackages.buildPythonApplication rec {
> -  version = "2.6";
> +let
> +  version = "2.6.1";
>    pname = "volatility";
> +in pythonPackages.buildPythonApplication rec {
> +  inherit version;
> +  inherit pname;

```suggestion
pythonPackages.buildPythonApplication rec {
  pname = "volatility";
  version = "2.6.1";
```
