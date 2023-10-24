From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Tue, 24 Oct 2023 20:05:13 +0000
Message-ID: <257525.rc1370755641@nixpkgs.nixlore.dev>
In-Reply-To: <257525.rc1370573282@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev> <257525.rc1370573282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#discussion_r1370755641
X-GitHub-Login: JulienMalka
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

Not sure about what you're referring to by `supportedPlatforms`, seen no other test using that. I've instead changed `handleTest` by `handleTestOn [ "x86_64-linux"]` in `all-tests.nix`
