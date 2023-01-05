From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: Implement cmdline-tools and patcher
Date: Thu, 05 Jan 2023 06:53:34 +0000
Message-ID: <208793.rc1062157677@nixpkgs.nixlore.dev>
In-Reply-To: <208793.patch.9c4e43ab70c5@nixpkgs.nixlore.dev>
References: <208793@nixpkgs.nixlore.dev> <208793.patch.9c4e43ab70c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208793#discussion_r1062157677
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/examples/shell.nix b/pkgs/development/mobile/androidenv/examples/shell.nix
> @@ -138,11 +138,157 @@ pkgs.mkShell rec {
> [...]
> +      fi
> +      touch $out
> +    '';
> +
> +    sdkmanager-packages-test = pkgs.runCommand "sdkmanager-packages-test" {
> +      buildInputs = [ androidSdk jdk ];
> +    } ''
> +      output=$(sdkmanager --list)

Double quotes around the $(...)
