From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fprintd: add TOD support
Date: Thu, 01 Apr 2021 11:28:21 +0000
Message-ID: <117928.rc605580502@nixpkgs.nixlore.dev>
In-Reply-To: <117928.rc605217486@nixpkgs.nixlore.dev>
References: <117928@nixpkgs.nixlore.dev> <117928.rc605217486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117928#discussion_r605580502
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fprintd.nix b/nixos/modules/services/security/fprintd.nix
> @@ -27,27 +28,56 @@ in
> [...]
> +            default = pkgs.libfprint-2-tod1-goodix;
> +            defaultText = "pkgs.libfprint-2-tod1-goodix";
> +            description = ''
> +              Touch OEM Drivers (TOD) package to use.
> +            '';
> +          };
> +
> +          path = mkOption {

Alright. **If** the answer was that there is only 1 path per package I was going to suggest we do what we do with shell packages... you could add `passthru.driverPath = "/usr/lib/libfprint-2/tod-1"; # or whatever` to each possible driver package and then avoid the `driver.path` option entirely, automatically using `cfg.driver.driverPath` and saving the user having to specify the path. This is how things work when you type `users.users.ymatsiuk.shell = pkgs.bash`.
