From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] authelia: init at 4.37.5
Date: Tue, 07 Mar 2023 19:31:23 +0000
Message-ID: <180469.rc1128456722@nixpkgs.nixlore.dev>
In-Reply-To: <180469.patch.f1a2adbcbb53@nixpkgs.nixlore.dev>
References: <180469@nixpkgs.nixlore.dev> <180469.patch.f1a2adbcbb53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180469#discussion_r1128456722
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/authelia.nix b/nixos/modules/services/web-servers/authelia.nix
> @@ -0,0 +1,397 @@
> [...]
> +            Group = instance.group;
> +            ExecStart = "${execCommand} ${configArg}";
> +            Restart = "always";
> +            RestartSec = "5s";
> +            StateDirectory = "authelia-${instance.name}";
> +
> +            # Security options:
> +            AmbientCapabilities = "";

I don't see `ProtectSystem=strict|full`, did you try it with no avail?
