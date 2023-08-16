From: "simonrw" <simonrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shaka-packager: init at 2.6.1
Date: Wed, 16 Aug 2023 16:48:47 +0000
Message-ID: <231366.rc1296183496@nixpkgs.nixlore.dev>
In-Reply-To: <231366.rc1296181054@nixpkgs.nixlore.dev>
References: <231366@nixpkgs.nixlore.dev> <231366.rc1296181054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231366#discussion_r1296183496
X-GitHub-Login: simonrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/shaka-packager/default.nix b/pkgs/applications/video/shaka-packager/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  installPhase = ''
> +    install -m755 -D $src $out/bin/packager
> +  '';
> +
> +  passthru.tests = {
> +    simple = runCommand "${pname}-test" { } ''
> +      ${shaka-packager}/bin/packager -version

Thanks, that's a nice suggestion
