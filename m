From: "necrophcodr" <necrophcodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun-baseline: init at 0.7.0
Date: Thu, 27 Jul 2023 07:24:40 +0000
Message-ID: <203379.c1653049100@nixpkgs.nixlore.dev>
In-Reply-To: <203379@nixpkgs.nixlore.dev>
References: <203379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203379#issuecomment-1653049100
X-GitHub-Login: necrophcodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Having two distinct derivations seems a bit overkill to me, when in reality it's (more or less) a matter of building bun with zig normally, or with the CPU model specified as baseline. To be clear, I have not looked into the bun-baseline project to see if there are any additional patches applied to it, but given that the bun upstream codebase already has checks for this baseline compilation, I would expect not.
> 
> That sounds like a great idea! I initially wanted to modify the existing bun derivation, but I didn't know how to check the CPU model during compilation. If someone is more experienced with Nix, I think that approach would be better.

You may need to do some experimentation with this, but as far as I can tell, it's a matter of using `zig build` vs `zig build -Dcpu=baseline`. I could well be wrong though, as I have no real way to test if that would produce a binary that runs on older hardware.

From upstream build.zig:

```
...
        const is_baseline = arch.isX86() and (target.cpu_model == .baseline or
            !std.Target.x86.featureSetHas(target.getCpuFeatures(), .avx2));
...
```

What I'm saying though isn't modifying this during compilation, but instead have a `bun` derivation and a `bun-baseline` derivation specified in `all-packages.nix`, both both importing/performing a callPackage call on the same file, but maybe with different building parameters for zig.
