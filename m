From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/systems: add UEFI systems for i686, aarch64, x86_64 as examples
Date: Thu, 27 Apr 2023 10:07:40 +0000
Message-ID: <226145.rc1178932315@nixpkgs.nixlore.dev>
In-Reply-To: <226145.patch.de884df79fdf@nixpkgs.nixlore.dev>
References: <226145@nixpkgs.nixlore.dev> <226145.patch.de884df79fdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226145#discussion_r1178932315
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -221,6 +221,35 @@ rec {
> [...]
> +    rust.config = "x86_64-unknown-uefi";
> +    useLLVM = true;
> +    libc = null;
> +  };
> +
> +  aarch64-uefi = {
> +    # config = "aarch64-unknown-windows-msvc";
> +    config = "aarch64-pc-win32-coff";

```suggestion
    config = "aarch64-w64-mingw32";
```

This is the `config.sub` triple; see https://github.com/NixOS/nixpkgs/issues/226291#issuecomment-1525342950
