From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init duckling service
Date: Tue, 27 Apr 2021 01:29:10 +0000
Message-ID: <119672.rc620772156@nixpkgs.nixlore.dev>
In-Reply-To: <119672.rc615243816@nixpkgs.nixlore.dev>
References: <119672@nixpkgs.nixlore.dev> <119672.rc615243816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119672#discussion_r620772156
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/duckling.nix b/nixos/modules/services/misc/duckling.nix
> @@ -0,0 +1,64 @@
> [...]
> +          Port on which duckling will run.
> +        '';
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    users.users.duckling = {

[Documentation](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#DynamicUser=) has a reasonable explanation. In this service you can simply add `serviceConfig.DynamicUser = true;` and I think it will work.
