From: "rgrunbla" <rgrunbla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galene: init at 0.2
Date: Fri, 15 Jan 2021 09:51:51 +0000
Message-ID: <109414.rc558156590@nixpkgs.nixlore.dev>
In-Reply-To: <109414.rc557799534@nixpkgs.nixlore.dev>
References: <109414@nixpkgs.nixlore.dev> <109414.rc557799534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109414#discussion_r558156590
X-GitHub-Login: rgrunbla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/galene.nix b/nixos/modules/services/web-apps/galene.nix
> @@ -0,0 +1,130 @@
> [...]
> +      description = "galene";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      path = [ pkgs.galene ];
> +
> +      preStart =
> +        ''
> +          mkdir -m 0700 -p ${cfg.stateDir}

I went with your solution, @aanderse . I still use tmpfiles in the meantime for subdirectories, and for the management of the private key and certificate files: Galene supposes the private key and the cert have specific name and are in a specific directory, which I would like to be configurable too. So, I tried something with tmpfiles, I'm waiting for your feedbacks on this, this is probably a bit weird.
