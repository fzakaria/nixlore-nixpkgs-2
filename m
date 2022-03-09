From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mips64el support
Date: Wed, 09 Mar 2022 05:20:57 +0000
Message-ID: <161158.rc822295406@nixpkgs.nixlore.dev>
In-Reply-To: <161158.patch.ff69b8c2bf81@nixpkgs.nixlore.dev>
References: <161158@nixpkgs.nixlore.dev> <161158.patch.ff69b8c2bf81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161158#discussion_r822295406
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
> @@ -482,6 +482,55 @@ rec {
> [...]
> +  mipsisa64r6-linux-gnuabin32   = { gcc = { arch = "mips64r6"; abi = "n32"; }; };
> +  mipsisa64r6el-linux-gnuabin32 = { gcc = { arch = "mips64r6"; abi = "n32"; }; };
> +
> +  # 64bit pointers
> +  mips64-linux-gnuabi64         = { gcc = { arch = "mips64r2"; abi =  "64"; }; };
> +  mips64el-linux-gnuabi64       = { gcc = { arch = "mips64r2"; abi =  "64"; }; };
> +  mipsisa64r6-linux-gnuabi64    = { gcc = { arch = "mips64r6"; abi =  "64"; }; };
> +  mipsisa64r6el-linux-gnuabi64  = { gcc = { arch = "mips64r6"; abi =  "64"; }; };

Yes so these *names* are better for `exmaples.nix`. The *values* should be deduped, and given names without "linux" or "gnu vs musl", since that is no longer what they are about.

BTW see also https://github.com/NixOS/nixpkgs/blob/master/lib/systems/architectures.nix. That file is sadly not really engaged with everything else very much --- it should be incorperated better, someday. But I thought I would bring it up since this fine-grained, predictable, control over such specifics is somewhat reminiscent of it.
