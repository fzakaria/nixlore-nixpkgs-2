From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add ELFvx ABIs for PowerPC64
Date: Tue, 20 Jun 2023 01:51:31 +0000
Message-ID: <182807.rc1234650738@nixpkgs.nixlore.dev>
In-Reply-To: <182807.patch.b147fda6852b@nixpkgs.nixlore.dev>
References: <182807@nixpkgs.nixlore.dev> <182807.patch.b147fda6852b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182807#discussion_r1234650738
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -464,6 +472,8 @@ rec {
>              if lib.versionAtLeast (parsed.cpu.version or "0") "6"
>              then abis.gnueabihf
>              else abis.gnueabi
> +          # Default ppc64 BE to ELFv2
> +          else if isPower64 parsed && isBigEndian parsed then abis.gnuabielfv2

Were these two lines really essential?

They cause a problem: now if we parse `powerpc64-apple-linux-gnu` and then unparse it, we get back `powerpc64-apple-linux-gnuabielfv2`.  That disagrees with `gnu-config`:

```
$ /nix/store/rvxxihfvp9z7h4lw6w60lv7mvsn97dwn-gnu-config-2023-01-21/config.sub powerpc64-apple-linux-gnu
powerpc64-apple-linux-gnu
```

I still agree with nixpkgs PowerPC64-BE using elfv2, I just don't think the *triple parsing* routine is the right place to impose that default...

I've included a commit to revert these two lines as part of #235230; if that's a problem, or if there's a different way we should be handling this, please let me know.
