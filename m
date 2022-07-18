From: "aiotter" <aiotter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] blesh: init at 2022-07-24
Date: Mon, 18 Jul 2022 23:53:04 +0000
Message-ID: <181963.rc923947396@nixpkgs.nixlore.dev>
In-Reply-To: <181963.rc923710664@nixpkgs.nixlore.dev>
References: <181963@nixpkgs.nixlore.dev> <181963.rc923710664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181963#discussion_r923947396
X-GitHub-Login: aiotter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/ble.sh/default.nix b/pkgs/shells/bash/ble.sh/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    hash = "sha256-Gfo2S1t5Kdy+8TEDS4M5yhyRShvzQIljdE0MQK1CL+4=";
> +    fetchSubmodules = true;
> +  };
> +
> +  doCheck = true;
> +
> +  postInstall = ''
> +    mkdir -p "$out/bin"

On both bash-preexec and gitstatus packages, users take responsibility for sourcing `.sh` files. It seems there is no way other than calling one of the nix commands if you don't want to put ~/.bashrc under control of nix for them.
On the other hand, bash-completion is to be automatically sourced via `etc/profile.d`.

IMAO, it's helpful to have `ble.sh` in PATH so that users can easily source it. Do you see any unwanted effect by adding `ble.sh` symlink to PATH? If not, I want to have it there.
