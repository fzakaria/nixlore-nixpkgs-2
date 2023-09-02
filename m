From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gns3-server: init
Date: Sat, 02 Sep 2023 09:09:44 +0000
Message-ID: <252790.rc1313788668@nixpkgs.nixlore.dev>
In-Reply-To: <252790.rc1313592503@nixpkgs.nixlore.dev>
References: <252790@nixpkgs.nixlore.dev> <252790.rc1313592503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252790#discussion_r1313788668
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/gns3.nix b/nixos/modules/services/networking/gns3.nix
> @@ -0,0 +1,261 @@
> [...]
> +    in
> +    {
> +      description = "GNS3 Server";
> +
> +      after = [ "network.target" "network-online.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      wants = [ "network-online.target" ];
> +

Added GNS3 server configuration file to `X-Reload-Triggers` in SystemD unit.
