From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Tue, 24 Oct 2023 17:26:39 +0000
Message-ID: <257525.rc1370573282@nixpkgs.nixlore.dev>
In-Reply-To: <257525.r1695456284@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev> <257525.r1695456284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#discussion_r1370573282
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/clevis.nix b/nixos/tests/clevis.nix
> @@ -0,0 +1,440 @@
> [...]
> +                exit_code = self.proc.poll()
> +                if exit_code is not None and exit_code != 0:
> +                    raise Exception("swtpm process died")
> +      '';
> +    in
> +
> +    if !pkgs.stdenv.hostPlatform.isx86 then ''
> +      installer.succeed("true")

If the test only works on x86, then it should have the appropriate `supportedPlatforms`, rather than being a no-op derivation. I know `installer.nix` does it this way, but it probably shouldn't.
