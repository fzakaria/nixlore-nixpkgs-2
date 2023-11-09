From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gns3-server: init
Date: Thu, 09 Nov 2023 13:40:47 +0000
Message-ID: <252790.rc1388016673@nixpkgs.nixlore.dev>
In-Reply-To: <252790.rc1335152602@nixpkgs.nixlore.dev>
References: <252790@nixpkgs.nixlore.dev> <252790.rc1335152602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252790#discussion_r1388016673
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/gns3-server.nix b/nixos/modules/services/networking/gns3-server.nix
> @@ -0,0 +1,267 @@
> [...]
> +      description = "GNS3 Server";
> +
> +      after = [ "network.target" "network-online.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      wants = [ "network-online.target" ];
> +
> +      preStart = ''
> +        install -m660 ${configFile} /etc/gns3/gns3_server.conf

I tested, but unfortunately we cannot do that, see https://github.com/NixOS/nixpkgs/pull/252790#discussion_r1388012652
