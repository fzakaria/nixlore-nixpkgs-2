From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-providers.teleport: init at 7.3.0
Date: Wed, 22 Sep 2021 17:02:29 +0000
Message-ID: <138972.rc714141355@nixpkgs.nixlore.dev>
In-Reply-To: <138972.patch.9d128da59b2d@nixpkgs.nixlore.dev>
References: <138972@nixpkgs.nixlore.dev> <138972.patch.9d128da59b2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138972#discussion_r714141355
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/teleport/default.nix b/pkgs/applications/networking/cluster/terraform-providers/teleport/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    owner = "gravitational";
> +    repo = "teleport-plugins";
> +    rev = "v${version}";
> +    sha256 = "0bmib3ia8d46ylgdcwpyq9424rfhb6y9yccinn2pwfn8q0jysfjg";
> +  };
> +  vendorSha256 = null;
> +
> +  sourceRoot = "source/terraform";

This is the sole reason why it uses a custom derivation instead of the standardized `providers.json`: the provider lives under a subdirectory in the repo. I am not opposed to introducing a `sourceRoot` field to `providers.json` either, but this seemed like a less invasive option.
