From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bitlbee: added bitlbee to bitlbee group
Date: Tue, 28 Sep 2021 16:34:23 +0000
Message-ID: <139765.rc717756366@nixpkgs.nixlore.dev>
In-Reply-To: <139765.patch.f4c69e198ce8@nixpkgs.nixlore.dev>
References: <139765@nixpkgs.nixlore.dev> <139765.patch.f4c69e198ce8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139765#discussion_r717756366
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bitlbee.nix b/nixos/modules/services/networking/bitlbee.nix
> @@ -171,6 +171,7 @@ in
>          description = "BitlBee user";
>          home = "/var/lib/bitlbee";
>          createHome = true;

If this service doesn't create a lot of files, switching over to systemd's `DynamicUser` would be preferred.
If you enable that systemd then takes care of creating the state directory and picking up a uid/gid.
