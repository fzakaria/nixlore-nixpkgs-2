From: "hv15" <hv15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] sac2c: init at v1.3.3-MijasCosta-1026-g3af2
Date: Thu, 29 Dec 2022 14:00:48 +0000
Message-ID: <207183.rc1058969711@nixpkgs.nixlore.dev>
In-Reply-To: <207183@nixpkgs.nixlore.dev>
References: <207183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207183#discussion_r1058969711
X-GitHub-Login: hv15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/sac2c/sac2c-stdlib.nix b/pkgs/development/compilers/sac2c/sac2c-stdlib.nix
> @@ -0,0 +1,82 @@
> [...]
> +  '';
> +
> +  preInstall = ''
> +    mkdir -p $out/share
> +    cp -r $TMPDIR/.sac2crc $out/share/.sac2crc
> +  '';
> +
> +  # For some reason the libs bake in the ephemeral build path instead of the

Yes, this is a design choice to allow for 'local builds'... in particular with for SaC modules. I vaguely remember that @sbscholz, I, and maybe @ashinkarov had discussed moving way from using RPATHs (for this purpose) and it looked like using sac2crc entries might be the solution. At the time though sac2crc was still being progressed for 'package' installations, and not mature yet. Maybe the situations has changed?
