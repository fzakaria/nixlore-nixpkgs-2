From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl-debug-adapter: init at 1.0.5
Date: Sun, 03 Dec 2023 19:12:13 +0000
Message-ID: <259741.rc1413186121@nixpkgs.nixlore.dev>
In-Reply-To: <259741.patch.e6656031649f@nixpkgs.nixlore.dev>
References: <259741@nixpkgs.nixlore.dev> <259741.patch.e6656031649f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259741#discussion_r1413186121
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/perl-debug-adapter/package.nix b/pkgs/by-name/pe/perl-debug-adapter/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  };
> +
> +  npmDepsHash = "sha256-iw7+YC4qkrTVEJuZ9lnjNlUopTCp+fMNoIjFLutmrMw=";
> +
> +  npmBuildScript = "compile";
> +
> +  makeWrapperArgs = [
> +    "--prefix" "PATH" ":" "${perlInterpreter}/bin"

```suggestion
    "--prefix" "PATH" ":" "${lib.makeBinPath [ perlInterpreter ]}"
```
