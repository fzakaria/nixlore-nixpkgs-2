From: "gaelreyrol" <gaelreyrol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scaphandre: init at 0.5.0
Date: Sun, 25 Jun 2023 17:15:34 +0000
Message-ID: <238462.rc1241242661@nixpkgs.nixlore.dev>
In-Reply-To: <238462.rc1241234882@nixpkgs.nixlore.dev>
References: <238462@nixpkgs.nixlore.dev> <238462.rc1241234882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238462#discussion_r1241242661
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/scaphandre/default.nix b/pkgs/servers/scaphandre/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    passthru.tests = {
> +      stdout = runCommand "${pname}-test" {
> +        buildInputs = [
> +          scaphandre
> +          dieHook
> +        ];
> +      } ''
> +        ${scaphandre}/bin/scaphandre stdout -t 4 > $out  || die "Scaphandre failed to measure consumption"

Yes it does, I thought that when building the package it was going through the tests. Should I extract it into a nixosTest ? According to the [compatibility](https://hubblo-org.github.io/scaphandre-documentation/compatibility.html) page, the sensor is available on Intel & AMD but I don't know how to handle that.
