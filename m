From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bitlbee: added bitlbee to bitlbee group
Date: Tue, 28 Sep 2021 19:12:07 +0000
Message-ID: <139765.rc717886867@nixpkgs.nixlore.dev>
In-Reply-To: <139765.rc717756366@nixpkgs.nixlore.dev>
References: <139765@nixpkgs.nixlore.dev> <139765.rc717756366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139765#discussion_r717886867
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bitlbee.nix b/nixos/modules/services/networking/bitlbee.nix
> @@ -171,6 +171,7 @@ in
>          description = "BitlBee user";
>          home = "/var/lib/bitlbee";
>          createHome = true;

> Unsure if this will break existing setups, but I will try DynamicUser when I get the time to do so.

It shouldn't AFAIK. systemd always tries to reuse the last uid/gid if available, so existing setups should continue to use the same (fixed) id as before. If for some reason it isn't, it automatically updates the file ownership to match the new (generated) one. (This is why `DynamicUser` shouldn't be used if you have a lot of state files)
