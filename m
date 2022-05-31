From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/systems: rename examples.nix to all.nix, include alias
Date: Tue, 31 May 2022 11:59:51 +0000
Message-ID: <175341.rc885548438@nixpkgs.nixlore.dev>
In-Reply-To: <175341.rc884945029@nixpkgs.nixlore.dev>
References: <175341@nixpkgs.nixlore.dev> <175341.rc884945029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175341#discussion_r885548438
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/all.nix b/lib/systems/all.nix
> @@ -0,0 +1,336 @@
> +# These can be passed to nixpkgs as either the `localSystem` or

I meant:
```nix
  all = import ./all.nix { inherit lib; };
  examples = import ./examples.nix { inherit lib; };
```
We can't change the file structure yet since people might be importing `lib/systems/examples.nix` directly for whatever reason, so this file should just have a 1-1 mapping of the directory structure.
