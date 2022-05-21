From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keter: init at 2.0.1
Date: Sat, 21 May 2022 23:30:09 +0000
Message-ID: <162484.rc878771590@nixpkgs.nixlore.dev>
In-Reply-To: <162484.r980883838@nixpkgs.nixlore.dev>
References: <162484@nixpkgs.nixlore.dev> <162484.r980883838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162484#discussion_r878771590
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/keter/config.nix b/nixos/modules/services/web-servers/keter/config.nix
> @@ -0,0 +1,87 @@
> [...]
> +      RestartSec = "10s";
> +    };
> +
> +    after = [
> +      "network.target"
> +      "local-fs.target"
> +      "postgresql.service"
> +      "redis.service"

Which Redis? The Redis NixOS module supports multiple instances, go look at that, and add an instance to this module.
