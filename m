From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/image: systemd-repart based GPT image builder
Date: Wed, 26 Jul 2023 11:11:48 +0000
Message-ID: <245250.rc1274802974@nixpkgs.nixlore.dev>
In-Reply-To: <245250.rc1273817736@nixpkgs.nixlore.dev>
References: <245250@nixpkgs.nixlore.dev> <245250.rc1273817736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245250#discussion_r1274802974
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/gpt.nix b/nixos/modules/image/gpt.nix
> @@ -0,0 +1,202 @@
> [...]
> +      pkgs.runCommand cfg.name
> +        {
> +          nativeBuildInputs = with pkgs; [
> +            fakeroot
> +            systemd
> +          ] ++ fileSystemTools;
> +        } ''
> +        amendedRepartDefinitions=$(${amendRepartDefinitions} ${partitions} ${definitionsDirectory})

Ah on further inspection is already works as expected.

Can just set `.source = "${derivation here}`
