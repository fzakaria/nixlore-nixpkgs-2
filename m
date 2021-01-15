From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Fri, 15 Jan 2021 10:28:48 +0000
Message-ID: <109393.rc558211162@nixpkgs.nixlore.dev>
In-Reply-To: <109393.rc557810926@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev> <109393.rc557810926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#discussion_r558211162
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bee.nix b/nixos/modules/services/networking/bee.nix
> @@ -0,0 +1,166 @@
> [...]
> +    };
> +  };
> +
> +  ### implementation
> +
> +#  config = mkIf cfg.enable {
> +  config = {
> +    systemd.services.bee =

i still lack the necessary high-level perspective on Nix to answer this. and i don't really grasp what that line means, or how that affects the end results.

a concern of mine: i think, with weak confidence, that it's better to configure the executable by feeding it command line arguments based on the nix file, than emitting a generated config file and feeding that to the exe. if we use the upstream service, then it has a fixed, config file based `ExecStart` entry.
