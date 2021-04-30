From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cagebreak: 1.6.0 -> 1.7.0
Date: Fri, 30 Apr 2021 14:48:08 +0000
Message-ID: <119963.rc623936445@nixpkgs.nixlore.dev>
In-Reply-To: <119963.rc623926168@nixpkgs.nixlore.dev>
References: <119963@nixpkgs.nixlore.dev> <119963.rc623926168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119963#discussion_r623936445
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cagebreak.nix b/nixos/tests/cagebreak.nix
> @@ -56,6 +56,10 @@ in
>        '';
>      };
>  
> +    # Normal QEMU drivers don't work after wlroots 0.13 it seems, fix ported
> +    # from #119615
> +    environment.variables.QEMU_OPTS = "-vga virtio";

I agree that it's rather mystifying, but it _does_ work (test passes with this line and fails without this line)
