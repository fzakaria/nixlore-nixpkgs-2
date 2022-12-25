From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] syncthing: add support for untrusted devices
Date: Sun, 25 Dec 2022 21:28:52 +0000
Message-ID: <205653.rc1056999834@nixpkgs.nixlore.dev>
In-Reply-To: <205653.patch.22e1998cb828@nixpkgs.nixlore.dev>
References: <205653@nixpkgs.nixlore.dev> <205653.patch.22e1998cb828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205653#discussion_r1056999834
X-GitHub-Login: SuperSandro2000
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

```suggestion
  syncthing = handleTest ./syncthing {};
  syncthing-init = handleTest ./syncthing/init.nix {};
  syncthing-relay = handleTest ./syncthing/relay.nix {};
  syncthing-declarative = handleTest ./syncthing/declarative.nix {};
```
maybe, not sure
