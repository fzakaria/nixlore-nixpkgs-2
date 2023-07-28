From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hnswlib: init at 0.7.0
Date: Fri, 28 Jul 2023 08:26:59 +0000
Message-ID: <245828.rc1277262894@nixpkgs.nixlore.dev>
In-Reply-To: <245828.rc1277109239@nixpkgs.nixlore.dev>
References: <245828@nixpkgs.nixlore.dev> <245828.rc1277109239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245828#discussion_r1277262894
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hnswlib/default.nix b/pkgs/development/libraries/hnswlib/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    ${python.interpreter} update_gen_data.py
> +    popd
> +  '';
> +
> +  # this is a header only library so that we don't need to build it
> +  dontUseCmakeConfigure = !finalAttrs.doCheck;
> +
> +  dontBuild = !finalAttrs.doCheck;

So there will be 2 use cases, one where python is included and the check phase runs and one where the check phase doesn't run and python is not enabled.
Maybe we can just put a comment to say that somewhere ?
How about something like (correct me if I'm wrong of course)
```
2 use cases
- for the python module, we want to run the check and the cmake configure phase
- for the c++ only version, cmake doesn't run and it doesn't export a python module.
```
