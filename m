From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] syncthing: add support for untrusted devices
Date: Mon, 26 Dec 2022 16:38:33 +0000
Message-ID: <205653.rc1057293758@nixpkgs.nixlore.dev>
In-Reply-To: <205653.rc1056999834@nixpkgs.nixlore.dev>
References: <205653@nixpkgs.nixlore.dev> <205653.rc1056999834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205653#discussion_r1057293758
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -604,9 +604,10 @@ in {
> [...]
>    sympa = handleTest ./sympa.nix {};
> -  syncthing = handleTest ./syncthing.nix {};
> -  syncthing-init = handleTest ./syncthing-init.nix {};
> -  syncthing-relay = handleTest ./syncthing-relay.nix {};
> +  syncthing = handleTest ./syncthing/syncthing.nix {};
> +  syncthing-init = handleTest ./syncthing/syncthing-init.nix {};
> +  syncthing-relay = handleTest ./syncthing/syncthing-relay.nix {};
> +  syncthing-declarative = handleTest ./syncthing/syncthing-declarative.nix {};

it would be nice, now that I think of it I would keep `syncthing-relay = handleTest ./syncthing-relay.nix {};` 
@SuperSandro2000 do you think it would be good to move syncthing relay in the top directory for tests again?  syncthing-relay is a software on its own.
