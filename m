From: "jhvst" <jhvst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] opengl: use requiredKernelConfig
Date: Wed, 30 Nov 2022 12:04:47 +0000
Message-ID: <187588.c1332046043@nixpkgs.nixlore.dev>
In-Reply-To: <187588@nixpkgs.nixlore.dev>
References: <187588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187588#issuecomment-1332046043
X-GitHub-Login: jhvst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating on this as I'm ran into it again. Seemingly, the error message is blocking this PR.

The printing happens here: https://github.com/NixOS/nixpkgs/blob/9477fa1e44c16804b8c1743d25264f9e3b26c219/nixos/modules/system/activation/top-level.nix#L114

The pattern matching is here: https://github.com/NixOS/nixpkgs/blob/75025ad5e1c991f13c47dd283d69ae852b38e2a2/pkgs/os-specific/linux/kernel/manual-config.nix#L64

The implementation are here: https://github.com/NixOS/nixpkgs/blob/9477fa1e44c16804b8c1743d25264f9e3b26c219/nixos/modules/system/boot/kernel.nix#L297

I suggest to extend `isYes` with an optional argument for finer description.

```
 isYes = option (optional reason): {
            assertion = config: config.isYes option;
            message = "CONFIG_${option} is not yes!" ++ reason ? " ${reason}" : "";
            configLine = "CONFIG_${option}=y";
};
```

I don't know much about Nix standard library so no idea how to write this in a good manner, but you get the idea. @rnhmjoj do you think this is a good abstraction to extend? I think anything else is the wrong place to implement this change. Allowing other assertions to also include more data seems like useful outside of this PR.

And, if you think it's a good idea, can you take the initiative and do the extension for me? I can submit working code if you rather have me do it, but I can't promise I won't overthink it with my lack of Nix knowledge just to reiterate it then here.
