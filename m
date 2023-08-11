From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netbird-server: init module
Date: Fri, 11 Aug 2023 12:36:58 +0000
Message-ID: <247118.rc1291288437@nixpkgs.nixlore.dev>
In-Reply-To: <247118.rc1284676063@nixpkgs.nixlore.dev>
References: <247118@nixpkgs.nixlore.dev> <247118.rc1284676063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247118#discussion_r1291288437
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird-server.nix b/nixos/modules/services/networking/netbird-server.nix
> @@ -0,0 +1,336 @@
> [...]
> +        cp ${managementFile} ${stateDir}/config.json
> +        cat ${stateDir}/config.json
> +
> +        mkdir -p ${stateDir}/data
> +
> +        rm -rf ${stateDir}/web-ui
> +        mkdir -p ${stateDir}/web-ui
> +        cp -R ${pkgs.netbird-dashboard}/* ${stateDir}/web-ui

It's quite unfortunate that they require envsubst instead of accessing the environment variables directly... I don't like copying each time but it seems like this is currently necessary - unless upstream changes the process.

On that note: In https://github.com/netbirdio/dashboard/issues/242 one of the maintainers (?) noted that they would accept contributions to make this process easier to host without docker. I imagine that a simple PR to upstream that replaces this envsubst by just accessing `process.env.SomeVar` in their config.ts would solve this for us and for them.
