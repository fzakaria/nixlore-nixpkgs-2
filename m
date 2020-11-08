From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Evolution ews: wrap evolution and evolution data server, fix nixos module.
Date: Sun, 08 Nov 2020 15:17:25 +0000
Message-ID: <103135.rc519431477@nixpkgs.nixlore.dev>
In-Reply-To: <103135.patch.d671677eab09@nixpkgs.nixlore.dev>
References: <103135@nixpkgs.nixlore.dev> <103135.patch.d671677eab09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103135#discussion_r519431477
X-GitHub-Login: jtojnar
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

Also since this is a function rather than derivation, it cannot be used directly. It would be nice if this was a derivation with a default list of plug-ins (either all or none) that could be changed by `.override` just like the other plug-in wrappers allow.
