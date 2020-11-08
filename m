From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Evolution ews: wrap evolution and evolution data server, fix nixos module.
Date: Sun, 08 Nov 2020 18:45:33 +0000
Message-ID: <103135.rc519462120@nixpkgs.nixlore.dev>
In-Reply-To: <103135.rc519430769@nixpkgs.nixlore.dev>
References: <103135@nixpkgs.nixlore.dev> <103135.rc519430769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103135#discussion_r519462120
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20208,6 +20208,8 @@ in
>    inherit (gnome3) evince;
>    evolution-data-server = gnome3.evolution-data-server;
>    evolution-ews = callPackage ../applications/networking/mailreaders/evolution/evolution-ews { };
> +  evolution = callPackage ../applications/networking/mailreaders/evolution/evolution { };
> +  evolutionBundle = callPackage ../applications/networking/mailreaders/evolution/evolution/wrapper.nix { };

If we are to talk about naming: the problem is that this is rather an evolution-data-server-with-plugins. Where evolution somehow counts as a plugin. an evolutionWithPlugins which can possibly *not* contain evolution but only evolution-data-server would be somewhat strange. So I welcome better naming suggestions which can convey that.
