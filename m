From: "n0emis" <n0emis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netbox: init at 3.1.10
Date: Sun, 20 Mar 2022 18:57:46 +0000
Message-ID: <162624.rc830659100@nixpkgs.nixlore.dev>
In-Reply-To: <162624.rc825293701@nixpkgs.nixlore.dev>
References: <162624@nixpkgs.nixlore.dev> <162624.rc825293701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162624#discussion_r830659100
X-GitHub-Login: n0emis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/netbox.nix b/nixos/modules/services/web-apps/netbox.nix
> @@ -0,0 +1,227 @@
> [...]
> +    sudo -u netbox ${pkg}/bin/netbox "$@"
> +  '');
> +  defaultServiceConfig = {
> +    WorkingDirectory = "${cfg.dataDir}";
> +    User = "netbox";
> +    Group = "netbox";
> +    StateDirectory = "netbox";
> +    StateDirectoryMode = "0750";

this is needed for the webserver, which delivers the static files
