From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/modules/flake/source-info: new module
Date: Wed, 13 Jul 2022 12:17:30 +0000
Message-ID: <179772.rc920008276@nixpkgs.nixlore.dev>
In-Reply-To: <179772.rc911965312@nixpkgs.nixlore.dev>
References: <179772@nixpkgs.nixlore.dev> <179772.rc911965312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179772#discussion_r920008276
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/flake/source-info.nix b/nixos/modules/flake/source-info.nix
> @@ -0,0 +1,31 @@
> [...]
> +        re-deployments if the flake repository changes but the
> +        specific system configuration does not change.
> +      '';
> +    };
> +  };
> +
> +  config = {
> +    system.configurationRevision = mkIf (sourceInfo ? rev) sourceInfo.rev;

@roberth Do we solve this later as a part of NixOS/rfcs#125?
