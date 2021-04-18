From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-docs: when to prefer passthru.tests over installCheckPhase
Date: Sun, 18 Apr 2021 11:16:31 +0000
Message-ID: <119731.rc615383380@nixpkgs.nixlore.dev>
In-Reply-To: <119731.rc615367755@nixpkgs.nixlore.dev>
References: <119731@nixpkgs.nixlore.dev> <119731.rc615367755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119731#discussion_r615383380
X-GitHub-Login: Ekleog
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

I'd personally kind of prefer having the `let ... in ...` trick, even though it's not yet canonical, for the reason mentioned by @raboof of actually testing what we think we're testing. As for embedding wrapped derivations inline, if people think it looks bad (which makes sense) one solution would be to have a separate file that looks like:
```nix
# .../tests.nix
{ runCommand }:
key: version:
{
    version-check = runCommand "key-help" {} ''
      ${key}/bin/KeY --help | grep -Fw ${version}
      touch $out
    '';
}
```

Which would then be called with:
```nix
{ /* ... */ }:
let
  key = mkDerivation {
    # ...
    passthru.tests = callPackage ./tests.nix {} key version;
  };
in key
```
