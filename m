From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lxd-image-server: init at 0.0.4
Date: Wed, 03 Nov 2021 11:39:56 +0000
Message-ID: <144174.rc741854223@nixpkgs.nixlore.dev>
In-Reply-To: <144174.patch.e7fd175e979f@nixpkgs.nixlore.dev>
References: <144174@nixpkgs.nixlore.dev> <144174.patch.e7fd175e979f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144174#discussion_r741854223
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/lxd-image-server.nix b/nixos/modules/services/networking/lxd-image-server.nix
> @@ -0,0 +1,142 @@
> [...]
> +            missingok
> +            rotate 21
> +            compress
> +            delaycompress
> +            copytruncate
> +            notifempty
> +        }
> +      '';

```suggestion
      services.logrotate.paths.lxd-image-server = {
        path = "/var/log/lxd-image-server/lxd-image-server.log";
        frequency = "daily";
        keep = 21;
        extraConfig = ''
          missingok
          compress
          delaycompress
          copytruncate
          notifempty
        '';
  };
```

Why? By using `extraConfig` instead of `paths` the user is completely unable to tweak log rotation.
