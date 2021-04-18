From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-docs: when to prefer passthru.tests over installCheckPhase
Date: Sun, 18 Apr 2021 09:54:01 +0000
Message-ID: <119731.rc615373508@nixpkgs.nixlore.dev>
In-Reply-To: <119731.rc615367755@nixpkgs.nixlore.dev>
References: <119731@nixpkgs.nixlore.dev> <119731.rc615367755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119731#discussion_r615373508
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -134,7 +134,29 @@ Attribute Set `lib.platforms` defines [various common lists](https://github.com/
> [...]
> +      version-check = runCommand "key-help" {} ''
> +        ${key}/bin/KeY --help | grep -Fw ${version}
> +        touch $out
> +      '';
> +    }
> +  }
> +};
> +in key

> ugly `let ... in ...` wrapped derivations, which do not look very canonical

I agree the `let ... in ...` is rather awkward (I saw it in another passthru).

> I think it's really much cleaner to just `callPackage` a separate derivation file with tests. Or if it must really be inline pass `pkgs` as an argument (both work because pkgs is a fixed-point).

Using `callPackage` (or passing `pkgs` - or perhaps even the package itself?) looks neater, but is a bit dangerous: if you add any overrides to the package, the tests exposed by the package-with-overrides will still test the package-without-overrides. If that's a limitation we're happy to live with then that works for me ;).

So perhaps the guidance we should document is: if it's a check that is expected to be quick and can be easily expressed inline, add it to the `installCheckPhase`, otherwise move it to its own file and add it to `passthru.tests`?
