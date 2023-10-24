From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Tue, 24 Oct 2023 19:10:58 +0000
Message-ID: <257525.rc1370703240@nixpkgs.nixlore.dev>
In-Reply-To: <257525.rc1370573400@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev> <257525.rc1370573400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#discussion_r1370703240
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/clevis.nix b/nixos/tests/clevis.nix
> @@ -0,0 +1,440 @@
> [...]
> +
> +        default_flags = {**hd_flags, **qemu_flags}
> +
> +        def create_machine_named(name):
> +            return create_machine({**default_flags, "name": name})
> +      '';
> +
> +      tpmEmulator = ''

Not really, I've tried. The problem here is that the tpm has to persist to the second vm that is created via `create_machine_named`. I am not sure but I think that with #229035 the `swtpm` socket is destroyed after the installer shutdowns.
