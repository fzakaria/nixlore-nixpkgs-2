From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xemu: init at 0.7.84
Date: Thu, 16 Feb 2023 01:01:22 +0000
Message-ID: <216528.rc1107900021@nixpkgs.nixlore.dev>
In-Reply-To: <216528.patch.379bb7c2afe2@nixpkgs.nixlore.dev>
References: <216528@nixpkgs.nixlore.dev> <216528.patch.379bb7c2afe2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216528#discussion_r1107900021
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/xemu/default.nix b/pkgs/applications/emulators/xemu/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +    "--meson=meson"
> +    "--target-list=i386-softmmu"
> +    "--disable-werror"
> +  ];
> +
> +  buildFlags = [ "qemu-system-i386" ];
> +
> +  preConfigure = ''

```suggestion
  preConfigure = let
    branch = "master";
    commit = "d8fa50e524c22f85ecb2e43108fd6a5501744351";
  in ''
```
