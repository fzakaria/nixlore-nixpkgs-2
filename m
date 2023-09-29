From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gns3-server: init
Date: Fri, 29 Sep 2023 11:13:53 +0000
Message-ID: <252790.rc1341239754@nixpkgs.nixlore.dev>
In-Reply-To: <252790.rc1335152602@nixpkgs.nixlore.dev>
References: <252790@nixpkgs.nixlore.dev> <252790.rc1335152602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252790#discussion_r1341239754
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

@RaitoBezarius Hello. Thanks for the review.

Unfortunately I cannot because I use the replace-secret binary on this `/etc/gns3/gns3_server.conf` file, to replace the `@AUTH_PASSWORD@` placeholder by the password file specified in the module configuration during pre-start phase of the SystemD service.
