From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yabridge,yabridgectl: init at 3.0.0
Date: Sat, 09 Jan 2021 16:20:43 +0000
Message-ID: <108835.rc554444194@nixpkgs.nixlore.dev>
In-Reply-To: <108835.patch.26a970df503c@nixpkgs.nixlore.dev>
References: <108835@nixpkgs.nixlore.dev> <108835.patch.26a970df503c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108835#discussion_r554444194
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/yabridge/default.nix b/pkgs/tools/audio/yabridge/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +    sha256 = "0fg3r12hk8xm4698pbw9rjzcgrmibc2l3651pj96w0dzn6kyxi2g";
> +  };
> +
> +  # Unpack subproject sources
> +  postUnpack = ''(
> +    cd "$sourceRoot/subprojects"
> +    cp -R --no-preserve=mode,ownership ${bitsery.src} bitsery-${bitsery.version}
> +    tar -xf bitsery-patch-${bitsery.version}.tar.xz

unpacking is not as easy. One of the reasons why I would prefer the separation.
