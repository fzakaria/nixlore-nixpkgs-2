From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zigHook: support zig 0.11
Date: Sun, 06 Aug 2023 04:13:36 +0000
Message-ID: <247437.rc1285149646@nixpkgs.nixlore.dev>
In-Reply-To: <247437.patch.77f4150be65b@nixpkgs.nixlore.dev>
References: <247437@nixpkgs.nixlore.dev> <247437.patch.77f4150be65b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247437#discussion_r1285149646
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/setup-hook.sh b/pkgs/development/compilers/zig/setup-hook.sh
> @@ -20,8 +20,6 @@
>  # https://github.com/NixOS/nixpkgs/pull/241741#issuecomment-1624227485
>  # https://github.com/ziglang/zig/issues/14281#issuecomment-1624220653
>  
> -readonly zigDefaultFlagsArray=("-Drelease-safe=true" "-Dcpu=baseline")

Instead of spreading the macro substitution around all the text, it is better to concentrate it here:

```bash
readonly zigDefaultFlagsArray=(@zig_default_flags@)
```
