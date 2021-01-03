From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: create boot entries for specialisations
Date: Sun, 03 Jan 2021 18:46:27 +0000
Message-ID: <108338.rc551040838@nixpkgs.nixlore.dev>
In-Reply-To: <108338.patch.13fad0f81b2b@nixpkgs.nixlore.dev>
References: <108338@nixpkgs.nixlore.dev> <108338.patch.13fad0f81b2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108338#discussion_r551040838
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-boot.nix b/nixos/tests/systemd-boot.nix
> @@ -39,6 +39,29 @@ in
>      '';
>    };
>  
> +  # Check that specialisations create corresponding boot entries.

For testing something like this, where we don't actually boot the systemd entry, I'd prefer a python-only test suite that (for example) outputs systemd boot entries to a temporary boot directory.  But, our python script isn't currently set up to be easily testable in this way, so I think this suffices for the time being.
