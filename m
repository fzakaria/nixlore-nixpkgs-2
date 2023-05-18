From: "nickgerace" <nickgerace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reindeer: init at unstable-2023-05-18
Date: Thu, 18 May 2023 22:01:18 +0000
Message-ID: <232699.rc1198347397@nixpkgs.nixlore.dev>
In-Reply-To: <232699.rc1198246907@nixpkgs.nixlore.dev>
References: <232699@nixpkgs.nixlore.dev> <232699.rc1198246907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232699#discussion_r1198347397
X-GitHub-Login: nickgerace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/reindeer/default.nix b/pkgs/development/tools/reindeer/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    {
> +      description = "Reindeer is a tool which takes Rust Cargo dependencies and generates Buck build rules";
> +      homepage = "https://github.com/facebookincubator/reindeer";
> +      license = with licenses; [ mit ];
> +      maintainers = with maintainers; [ nickgerace ];
> +    };
> +
> +  passthru.updateScript = nix-update-script { };

Ah I see! Okay getting closer. I set the version to yesterday and tried to see what would happen when I ran the following command: `nix-shell maintainers/scripts/update.nix --argstr package reindeer`. Seems like I need to tell it that I need the `Cargo.lock` file to be generated because it does not exist.

```
Running update for:
 - reindeer-unstable-2023-05-17: UPDATING ...
 - reindeer-unstable-2023-05-17: ERROR

--- SHOWING ERROR LOG FOR reindeer-unstable-2023-05-17 ----------------------

this derivation will be built:
  /nix/store/b3hm4sfh9pfn6gbxxsq1qyk7jiwnb164-reindeer-unstable-2023-05-18.drv
building '/nix/store/b3hm4sfh9pfn6gbxxsq1qyk7jiwnb164-reindeer-unstable-2023-05-18.drv'...
error: builder for '/nix/store/b3hm4sfh9pfn6gbxxsq1qyk7jiwnb164-reindeer-unstable-2023-05-18.drv' failed with exit code
 1;
       last 5 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/qhiyv03qifwzdhg3z0yhvmzbklz7abfx-source
       > source root is source
       > cp: cannot stat 'source/Cargo.lock': No such file or directory
       > /nix/store/crv0aygayvds8xwyqln2p1zrdsmfw54s-stdenv-darwin/setup: line 145: pop_var_context: head of shell_vari
ables not a function context
```

The [nix-update](https://github.com/Mic92/nix-update) repository has some interesting notes, but nothing related to specific "generate a `Cargo.lock` if it does not exist" behavior.

I also see in the [Rust documentation for nixpkgs](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md) that `allowBuiltinFetchGit` is "for usage outside nixpkgs". I presume that won't help us solve the issue here and that it is unrelated.
