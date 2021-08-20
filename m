From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openroad: init at 2.0
Date: Fri, 20 Aug 2021 10:55:12 +0000
Message-ID: <134910.rc692856485@nixpkgs.nixlore.dev>
In-Reply-To: <134910.patch.1387ce732dd4@nixpkgs.nixlore.dev>
References: <134910@nixpkgs.nixlore.dev> <134910.patch.1387ce732dd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134910#discussion_r692856485
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/openroad/default.nix b/pkgs/applications/science/electronics/openroad/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +  # Resynthesis needs access to the Yosys binaries.
> +  qtWrapperArgs = [ "--prefix PATH : ${yosys}/bin" ];
> +
> +  # Upstream uses vendored package versions for some dependencies, so regression testing is prudent
> +  # to see if there are any breaking changes in unstable that should be vendored as well.
> +  doCheck = false; # Disabled pending upstream release with fix for rcx log file creation.
> +  checkPhase = ''
> +    /build/source/test/regression

```suggestion
    test/regression
```
this can be different.
