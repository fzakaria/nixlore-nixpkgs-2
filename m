From: "aiotter" <aiotter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] blesh: init at 2022-07-24
Date: Mon, 18 Jul 2022 22:07:10 +0000
Message-ID: <181963.rc923900018@nixpkgs.nixlore.dev>
In-Reply-To: <181963.rc923710664@nixpkgs.nixlore.dev>
References: <181963@nixpkgs.nixlore.dev> <181963.rc923710664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181963#discussion_r923900018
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

Using nix-eval or other nix commands takes time and slows down the startup of bash. But on the first approach of the Stackoverflow answer the path is determined at compile time. It seems the desired option for ble.sh.
The reason why I injected the script to the bin is that I wanted to make the configuration as similar as possible to the way described at readme of ble.sh. And not all the people configure their bashrc in their configuration.nix (or darwin-configuration.nix for macOS).
I'm not familiar with the other bash-related packages on nix. I'll see how the others works without adding themselves to PATH.
