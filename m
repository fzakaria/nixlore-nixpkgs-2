From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] woodpecker: init at 0.15.1
Date: Wed, 20 Apr 2022 20:03:44 +0000
Message-ID: <169470.rc854509168@nixpkgs.nixlore.dev>
In-Reply-To: <169470.patch.d4b26e90569d@nixpkgs.nixlore.dev>
References: <169470@nixpkgs.nixlore.dev> <169470.patch.d4b26e90569d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169470#discussion_r854509168
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/woodpecker-cli/default.nix b/pkgs/development/tools/continuous-integration/woodpecker-cli/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    owner = "woodpecker-ci";
> +    repo = "woodpecker";
> +    rev = revision;
> +    sha256 = "sha256-ilywzKczcER7kO19X6vhn28HieeT7ZTSsoKyu802bS0=";
> +  };
> +
> +  buildPhase = ''
> +    make build-cli

Rather than rely on `make` you might be able to use `subPackages = [ "cmd/cli" ];` instead, and while I haven't tested it could resolve the failing to build on non-linux/amd64
