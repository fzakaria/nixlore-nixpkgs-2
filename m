From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Mon, 25 Oct 2021 14:52:30 +0000
Message-ID: <119110.rc735682868@nixpkgs.nixlore.dev>
In-Reply-To: <119110.patch.1bdb503184ba@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev> <119110.patch.1bdb503184ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#discussion_r735682868
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
> @@ -0,0 +1,447 @@
> [...]
> +        # System Call Filtering
> +        SystemCallFilter = "~" + lib.concatStringsSep " " (systemCallsList ++ [ "@resources" ]);
> +      } // cfgService;
> +    };
> +
> +    systemd.services.peertube = {
> +      description = "PeerTube daemon";
> +      after = [ "network.target" ]

According to https://www.freedesktop.org/software/systemd/man/systemd.unit.html and my testing we need to add `wants` here in a followup PR.

Edit: I mean the lines below not the network.target
