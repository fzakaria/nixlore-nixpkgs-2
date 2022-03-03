From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mips64el support
Date: Thu, 03 Mar 2022 22:33:09 +0000
Message-ID: <161158.rc819117752@nixpkgs.nixlore.dev>
In-Reply-To: <161158.rc816846232@nixpkgs.nixlore.dev>
References: <161158@nixpkgs.nixlore.dev> <161158.rc816846232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161158#discussion_r819117752
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
> @@ -17,6 +17,11 @@ rec {
>      isAarch32      = { cpu = { family = "arm"; bits = 32; }; };
>      isAarch64      = { cpu = { family = "arm"; bits = 64; }; };
>      isMips         = { cpu = { family = "mips"; }; };
> +    isMips32       = { cpu = { family = "mips"; bits = 32; }; };
> +    isMips64       = { cpu = { family = "mips"; bits = 64; }; };
> +    isMips64n32    = { cpu = { family = "mips"; }; abi = { abi = "n32"; }; };
> +    isMips64n64    =[{ cpu = { family = "mips"; }; abi = { abi = "64";  };  }
> +                     { cpu = { family = "mips"; bits = 64; }; abi = { name = "musl";  };  } ];

Thanks, I have implemented this in the two additional commits pushed on top of this PR.  Could you please review them?

> The solution is not change this, but changing how pkgsStatic works.

Wow, I never would have guessed that would have been the source of this problem.  To prevent hard-to-trace failures like this in the future, I have added a *commented-out* type check on the output of the parsedPlatform-staticification function.  I will submit a separate PR to uncomment it after this one is merged (in case the check causes build failures on obscure platforms).  We should still beef up the type check for parsed platforms at some point in the future.
