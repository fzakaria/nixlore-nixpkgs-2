From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zwave-js: module init, zwave-js-server: init at 1.33.0
Date: Sun, 07 May 2023 08:35:34 +0000
Message-ID: <230380.rc1186808500@nixpkgs.nixlore.dev>
In-Reply-To: <230380.rc1186735301@nixpkgs.nixlore.dev>
References: <230380@nixpkgs.nixlore.dev> <230380.rc1186735301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230380#discussion_r1186808500
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/zwave-js-server.nix b/nixos/modules/services/home-automation/zwave-js-server.nix
> @@ -0,0 +1,140 @@
> [...]
> +
> +    users.users."${cfg.user}" = {
> +      isSystemUser = true;
> +      inherit (cfg) group;
> +      extraGroups = [ "dialout" ];
> +    };
> +
> +    users.groups."${cfg.group}" = {};

Took a look at https://0pointer.net/blog/dynamic-users-with-systemd.html - seems like using DynamicUser should be possible, will give it a try!
