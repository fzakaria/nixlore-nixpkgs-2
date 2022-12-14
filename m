From: "jmillerpdt" <jmillerpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cudaPackages: add cudaFlags
Date: Wed, 14 Dec 2022 17:44:10 +0000
Message-ID: <205351.rc1048776462@nixpkgs.nixlore.dev>
In-Reply-To: <205351.rc1044813928@nixpkgs.nixlore.dev>
References: <205351@nixpkgs.nixlore.dev> <205351.rc1044813928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205351#discussion_r1048776462
X-GitHub-Login: jmillerpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mxnet/default.nix b/pkgs/applications/science/math/mxnet/default.nix
> @@ -2,11 +2,10 @@
>  , opencv3, gtest, blas, gomp, llvmPackages, perl
>  , cudaSupport ? config.cudaSupport or false, cudaPackages ? {}, nvidia_x11
>  , cudnnSupport ? cudaSupport
> -, cudaCapabilities ? [ "3.7" "5.0" "6.0" "7.0" "7.5" "8.0" "8.6" ]

> > If I implement a consistent cudaCapabilities to all the libraries, I would need to locally use the mappers to translate them into the variants need for the builder tools. I prefer this route, but it is less clean.
> 
> Yes, this is what I was thinking. I'm assuming that this kind of translation must be done on a per-package basis anyhow? Thus is the price of normalization?

We generate all the mappings based on the hardware spec (user choice, SASS/PTX, optional forward compatibility) in a single place then just choose the correct args at the library level.

So code like:
```
builtins.concatStringsSep "," cudaFlags.cudaRealArchs
```

expands to:
```
  cudaCapabilitiesString = lib.strings.concatStringsSep ","
    (cudaFlags.cudaArchMapper "sm"
      (if cudaCapabilities != null then cudaCapabilities else cudaFlags.cudaCapabilities));
```

Which works for changing the hardware generations, but won't deal with more complex cases like mixing SASS and PTX.  Some packages even optionally take in cudaPackages, so you cannot just default it.

> The use case I had in mind was for someone working with a cloud VM who wants to use one VM/GPU spec for some software and a different VM/GPU spec for other software. In a desktop situation, a user might have two GPUs of different models. But on second thought, I concede that these are relatively unique scenarios and workarounds are still possible. Happy to proceed here however you feel is most straightforward

I'm open to modifications to the PR if you have a suggested approach (Nix is not my day-to-day, so I could be missing a good idiom here), but if you no longer feel strongly this is something people will use then I'd propose keeping things clean and readable for the majority of users.

Users will always have the ability to look at the generated flag like `cMakeFlags` and just override as needed or create multiple platforms at the top-level (a more consistent approach given the ML library interdependences here).
