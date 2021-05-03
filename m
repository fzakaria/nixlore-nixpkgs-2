From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/installer: fix for i686-linux
Date: Mon, 03 May 2021 19:15:20 +0000
Message-ID: <121548.rc625307313@nixpkgs.nixlore.dev>
In-Reply-To: <121548.patch.b942e0f65084@nixpkgs.nixlore.dev>
References: <121548@nixpkgs.nixlore.dev> <121548.patch.b942e0f65084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121548#discussion_r625307313
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -75,7 +75,7 @@ let
>      else ''
>        def assemble_qemu_flags():
>            flags = "-cpu max"
> -          ${if system == "x86_64-linux"
> +          ${if (system == "x86_64-linux" || system == "i686-linux")
>              then ''flags += " -m 1024"''
>              else ''flags += " -m 768 -enable-kvm -machine virt,gic-version=host"''

`gic-version` smells like an ARM-specific change.

So I think the change is probably fine here.

Though I'm wondering why on ARM 768MiB of RAM is used vs 1024 on x86. (Not relevant to these changes)
