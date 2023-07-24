From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/image: systemd-repart based GPT image builder
Date: Mon, 24 Jul 2023 22:34:34 +0000
Message-ID: <245250.rc1272824856@nixpkgs.nixlore.dev>
In-Reply-To: <245250.rc1272824096@nixpkgs.nixlore.dev>
References: <245250@nixpkgs.nixlore.dev> <245250.rc1272824096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245250#discussion_r1272824856
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/gpt.nix b/nixos/modules/image/gpt.nix
> @@ -0,0 +1,199 @@
> [...]
> +
> +        partitions = pkgs.writeText "partitions.json" (builtins.toJSON finalPartitions);
> +      in
> +      pkgs.runCommand cfg.name
> +        {
> +          nativeBuildInputs = with pkgs; [
> +            fakeroot
> +            systemdMinimal

Fair. It's a build time dependency anyways.
