From: "madonius" <madonius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/alps: init module
Date: Fri, 22 Jul 2022 15:37:04 +0000
Message-ID: <180598.rc927774480@nixpkgs.nixlore.dev>
In-Reply-To: <180598.rc916746694@nixpkgs.nixlore.dev>
References: <180598@nixpkgs.nixlore.dev> <180598.rc916746694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180598#discussion_r927774480
X-GitHub-Login: madonius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/alps.nix b/nixos/modules/services/web-apps/alps.nix
> @@ -0,0 +1,99 @@
> [...]
> +  config = mkIf cfg.enable {
> +    systemd.services.alps = {
> +      description = "alps is a simple and extensible webmail.";
> +      documentation = [ "https://git.sr.ht/~migadu/alps" ];
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network-online.target" ];
> +
> +      path = with pkgs; [ coreutils ];

Sorry for lacking the understanding. Why is coreutils not needed here?
