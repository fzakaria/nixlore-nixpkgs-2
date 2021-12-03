From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell packages with separate bin outputs fail due to a reference cycle on aarch64-darwin
Date: Fri, 03 Dec 2021 10:14:38 +0000
Message-ID: <140774.c985394696@nixpkgs.nixlore.dev>
In-Reply-To: <140774@nixpkgs.nixlore.dev>
References: <140774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140774#issuecomment-985394696
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I can upload the failed build directory of ormolu (a failing haskell package) being built on aarch64-darwin if that helps?
> 
> This is of limited use because it doesn't really tell you what is wrong _in the installed outputs_. I'd expect that the references get introduced in `fixupPhase` which is after installation… I guess you could grep for the value of `niv.bin.outPath` and `nix.out.outPath` in the build directory and see if it turns up something interesting.
> 
> [This nix feature](https://github.com/NixOS/nix/blob/800e6e819492d54db2e41e6f16362eb0bed0bd5c/src/libstore/build/local-derivation-goal.cc#L2173) would be useful right about now…

If I do: `nix show-derivation /nix/store/120xvbzmkglal2zgq43bx8n82cn3q8h5-ghcid-0.8.7.drv` I can see the output directories in the store:

```
{
  "/nix/store/120xvbzmkglal2zgq43bx8n82cn3q8h5-ghcid-0.8.7.drv": {
    "outputs": {
      "bin": {
        "path": "/nix/store/781rfvh4fb9wjz33zr5y1nfli1fv5yzp-ghcid-0.8.7-bin"
      },
      "doc": {
        "path": "/nix/store/27ik61ijjsgjga35g5n021l8j30fqf6g-ghcid-0.8.7-doc"
      },
      "out": {
        "path": "/nix/store/wihaahmwj1hksyf117dqvi6s249dg23v-ghcid-0.8.7"
      }
    },
 
[...]
```

Those directories do have the built binaries in libs in there.  Would that be of more use? i.e, would the `fixupPhase` have occurred at that point?
