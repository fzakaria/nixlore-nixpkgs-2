From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plymouth: unstable-2021-10-18 -> unstable-2023-06-05
Date: Thu, 15 Jun 2023 13:57:22 +0000
Message-ID: <237908.rc1231060887@nixpkgs.nixlore.dev>
In-Reply-To: <237908.rc1231037553@nixpkgs.nixlore.dev>
References: <237908@nixpkgs.nixlore.dev> <237908.rc1231037553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237908#discussion_r1231060887
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
> @@ -184,19 +191,24 @@ in
> [...]
>                    fi
>                else
>                  echo "Missing theme dependency: $theme"
>                fi
>            done
> +          # Fixup references
> +          for theme in $out/*/*.plymouth; do
> +            sed -i "s,/nix/.*/share/plymouth/themes,$out," "$theme"

~~Without this bad things happen (I didn't originally have it and just had it symlink in)... Themes expect to be able to depend on each other and do so via relative paths that assume they are installed side-by-side~~

Edit: I misunderstood your above message. We may be able to do something like that, yeah! That would involve possibly a lot more machinery, though, to make sure they all end up in initrd. I'll investigate

I will adjust it to use `builtins.storeDir` here too though, because we might as well. I'm pretty sure other things in the plymouth module also expect `/nix` (which is why I didn't just use `storeDir` initially), but I'll have to go double check and fix them too then
