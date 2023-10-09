From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nitrokey-app2: switch to pypaBuildHook and fix the build
Date: Mon, 09 Oct 2023 12:22:30 +0000
Message-ID: <259962.rc1350236506@nixpkgs.nixlore.dev>
In-Reply-To: <259962.patch.48e6a7c70f7d@nixpkgs.nixlore.dev>
References: <259962@nixpkgs.nixlore.dev> <259962.patch.48e6a7c70f7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259962#discussion_r1350236506
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/nitrokey-app2/default.nix b/pkgs/tools/security/nitrokey-app2/default.nix
> @@ -17,11 +19,19 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> +  # The pyproject.toml file seems to be incomplete and does not generate
> +  # resources (i.e. run pyrcc5 and pyuic5) but the Makefile does.
>    preBuild = ''
>      make build-ui
>    '';
>  
>    nativeBuildInputs = with python3.pkgs; [
> +    flit-core

```suggestion
    flit-core
    pythonRelaxDepsHook
```
