From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus: 2.22.1 -> 2.22.2
Date: Thu, 19 Nov 2020 08:54:56 +0000
Message-ID: <104213.rc526691263@nixpkgs.nixlore.dev>
In-Reply-To: <104213.patch.20f3e3a02be1@nixpkgs.nixlore.dev>
References: <104213@nixpkgs.nixlore.dev> <104213.patch.20f3e3a02be1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104213#discussion_r526691263
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/default.nix b/pkgs/servers/monitoring/prometheus/default.nix
> @@ -59,7 +59,7 @@ in buildGoPackage rec {
>      cp -a $src/console_libraries $src/consoles $out/etc/prometheus
>    '';
>  
> -  doCheck = true;
> +  doCheck = !stdenv.isDarwin; # https://hydra.nixos.org/build/130673870/nixlog/1

Seems likely since upstream is also not testing on macOS: https://app.circleci.com/pipelines/github/prometheus/prometheus/9912/workflows/47d71aaf-7e51-4dc6-9ea7-0f8611f75e61/jobs/43784
