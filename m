From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mips64el support
Date: Thu, 03 Mar 2022 05:30:58 +0000
Message-ID: <161158.rc818327332@nixpkgs.nixlore.dev>
In-Reply-To: <161158.rc816846232@nixpkgs.nixlore.dev>
References: <161158@nixpkgs.nixlore.dev> <161158.rc816846232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161158#discussion_r818327332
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

Please check out https://github.com/a-m-joseph/nixpkgs/tree/nix-mips64el-democase, which contains this PR, #161162, the modification to `isMips64n64` above, and an `abort` in case the predicates don't trigger as expected.

Then evaluate (\*)

```
nix-build . -A pkgs.pkgsCross.mips64el-linux-gnuabi64.pkgsStatic.nix_2_4
```

You'll find that the `boost` expression's `isMips64n64` doesn't trigger.  Dumping `builtins.toJSON stdenv.hostPlatform.parsed` gives us this:

```json
{
  "_type": "system",
  "abi": {
    "_type": "abi",
    "name": "musl"
  },
  "cpu": {
    "_type": "cpu-type",
    "bits": 64,
    "family": "mips",
    "name": "mips64el",
    "significantByte": {
      "_type": "significant-byte",
      "name": "littleEndian"
    }
  },
  "kernel": {
    "_type": "kernel",
    "execFormat": {
      "_type": "exec-format",
      "name": "elf"
    },
    "families": {},
    "name": "linux"
  },
  "vendor": {
    "_type": "vendor",
    "name": "unknown"
  }
}
```

So unfortunately when you ask nixpkgs to build you a statically-linked mips64el binary, you get a `hostPlatform.abi` with only two fields, and the only one of those which can be usefully matched against is `abi="musl"`.

That's why I wrote the extra line in `lib/systems/inspect.nix` the way I did.  Thanks for prompting me to remember why, so it can be documented if necessary.

Also, `musl` is a libc, not an ABI.  In my humble opinion, `types.parsedPlatform` should include an additional `libc` field and should reject any "parsing" that fails to include `cpu`, `kernel`, `libc` and `abi.name`.  When a target tuple omits one of these four we should reconstruct it if possible, and otherwise abort.  Of the five fields in _cpu_`-`_vendor_`-`_kernel_`-`_libc_`abi`_abi_ only "vendor" is  ever truly not known.

(\*) Note: the repo above is a minimized demo case; it does not have enough of my PRs to successfully build a mips64el-linux-muslabi-nix like https://github.com/a-m-joseph/nixpkgs/tree/nix-mips64el does.
