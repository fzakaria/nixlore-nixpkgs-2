From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Sun, 29 Oct 2023 00:56:17 +0000
Message-ID: <122608.rc1375341097@nixpkgs.nixlore.dev>
In-Reply-To: <122608@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#discussion_r1375341097
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/flatten-references-graph/shell.nix b/pkgs/build-support/flatten-references-graph/shell.nix
> @@ -0,0 +1,49 @@
> [...]
> +pkgs.mkShell {
> +  inputsFrom = [ (pkgs.callPackage (import ./default.nix) { }) ];
> +  buildInputs = [
> +    helpers.format
> +    helpers.lint
> +    helpers.unittest
> +    # This is needed to plot graphs when DEBUG_PLOT is set to True.
> +    pkgs.python39Packages.pycairo

```suggestion
    pkgs.python3Packages.pycairo
```
