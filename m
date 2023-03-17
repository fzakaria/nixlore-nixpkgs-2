From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minidsp: init at 0.1.9
Date: Fri, 17 Mar 2023 21:29:18 +0000
Message-ID: <221696.rc1140726267@nixpkgs.nixlore.dev>
In-Reply-To: <221696.rc1140663739@nixpkgs.nixlore.dev>
References: <221696@nixpkgs.nixlore.dev> <221696.rc1140663739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221696#discussion_r1140726267
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/minidsp/default.nix b/pkgs/applications/audio/minidsp/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  nativeBuildInputs = lib.optionals stdenv.isLinux [pkg-config];
> +
> +  meta = with lib; {
> +    description = "A control interface for some MiniDSP products";
> +    homepage = "https://github.com/mrene/minidsp-rs";
> +    license = licenses.asl20;
> +    platforms = platforms.linux ++ platforms.darwin;

the dependency on `hidapi` will fail to build outside of linux/darwin/windows - the app could be built on these systems (given the right cargo features) but would only work with networked devices.  

feel free to add me as a maintainer as well :)
