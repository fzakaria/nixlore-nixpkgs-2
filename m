From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.sponsorblock: init
Date: Fri, 24 Jul 2020 13:03:47 +0000
Message-ID: <92507.rc460038625@nixpkgs.nixlore.dev>
In-Reply-To: <92507.patch.1d18e3502361@nixpkgs.nixlore.dev>
References: <92507@nixpkgs.nixlore.dev> <92507.patch.1d18e3502361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92507#discussion_r460038625
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/sponsorblock.nix b/pkgs/applications/video/mpv/scripts/sponsorblock.nix
> @@ -0,0 +1,54 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace sponsorblock.lua \
> +      --replace "python3" "${python3}/bin/python3" \
> +      --replace 'mp.find_config_file("scripts")' "\"$out/share/mpv/scripts\""
> +  '';
> +
> +  # Usage:
> +  # pkgs.wrapMpv pkgs.mpv-unwrapped {

Calling wrapMpv here is not necessary, since the wrapper is already part of pkgs.mpv.
```suggestion
  # pkgs.mpv.override {
```

See Line 21374 in nixpkgs/pkgs/top-level/all-packages.nix: `mpv = wrapMpv mpv-unwrapped {};`
