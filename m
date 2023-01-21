From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: platformio depends on <= starlette 0.21.0, but attempts to build with Nixpkgs's 0.23.0
Date: Sat, 21 Jan 2023 04:12:42 +0000
Message-ID: <211707.c1399173057@nixpkgs.nixlore.dev>
In-Reply-To: <211707@nixpkgs.nixlore.dev>
References: <211707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211707#issuecomment-1399173057
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here's my workaround to get it to build again:
> 
> ```diff
> diff --git a/pkgs/development/embedded/platformio/core.nix b/pkgs/development/embedded/platformio/core.nix
> index a9b6e156b87..1d5cd60022f 100644
> --- a/pkgs/development/embedded/platformio/core.nix
> +++ b/pkgs/development/embedded/platformio/core.nix
> @@ -42,7 +42,18 @@ with python3.pkgs; buildPythonApplication rec {
>      requests
>      semantic-version
>      spdx-license-list-data.json
> -    starlette
> +    (starlette.overrideAttrs
> +      (old: rec {
> +        version = "0.21.0";
> +        src = fetchPypi {
> +          pname = "starlette";
> +          inherit version;
> +          hash = "sha256-sbUjBe6PfPxIzeODSW98EauJfNcRKzPZmLExfcjvkCc=";
> +        };
> +        postPatch = "";
> +        doCheck = false;
> +        doInstallCheck = false;
> +      }))
>      tabulate
>      uvicorn
>      wsproto
> ```

The [original derivation](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/python-modules/starlette/default.nix) actually fetches sources from GitHub instead of PyPI.

I built it like this, and didn't need to disable any tests - not sure if that's related?

```nix
starlette.overrideAttrs ({ pname, ... }: rec {
  version = "0.21.0";
  src = fetchFromGitHub {
    owner = "encode";
    repo = pname;
    rev = version;
    hash = "sha256-wZtlKCD7eE4sCKfhFgWXywACAes8uo4HXkicJAMcgqk=";
  };
})
```
