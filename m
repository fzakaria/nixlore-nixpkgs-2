From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] c2FmZQ: init at 0.4.8
Date: Thu, 26 Oct 2023 01:45:05 +0000
Message-ID: <258558.rc1372479631@nixpkgs.nixlore.dev>
In-Reply-To: <258558@nixpkgs.nixlore.dev>
References: <258558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258558#discussion_r1372479631
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/c2FmZQ-server.nix b/nixos/modules/services/web-apps/c2FmZQ-server.nix
> @@ -0,0 +1,138 @@
> [...]
> +        }
> +      '';
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    systemd.services.c2FmZQ-server = {
> +      description = "c2FmZQ is an application that can securely encrypt, store, and share files, including but not limited to pictures and videos.";

This seems very long for a systemd unit description. There aren't really any rules against this, but it feels like it sticks out compared to any other service in `systemctl list-units`. Have a look at https://www.freedesktop.org/software/systemd/man/latest/systemd.unit.html#Description=

```suggestion
      description = "c2FmZQ is an application that can securely encrypt, store, and share files, including but not limited to pictures and videos.";
```
