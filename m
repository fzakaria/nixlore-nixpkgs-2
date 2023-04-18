From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] owmods-cli: init at 0.10.0
Date: Tue, 18 Apr 2023 14:29:58 +0000
Message-ID: <226771.rc1170129072@nixpkgs.nixlore.dev>
In-Reply-To: <226771.patch.06e023e4cf8e@nixpkgs.nixlore.dev>
References: <226771@nixpkgs.nixlore.dev> <226771.patch.06e023e4cf8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226771#discussion_r1170129072
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/owmods-cli/default.nix b/pkgs/applications/misc/owmods-cli/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    owner = "Bwc9876";
> +    repo = "ow-mod-man";
> +    rev = "cli_v${version}";
> +    sparseCheckout = [
> +      "owmods_cli"
> +      "owmods_core"
> +      "xtask"
> +    ];

So, something unfortunate happened here. I'm not a Nix expert, but I have accidentally caused this one before, so I'm aware of how it happened.

When I first tried to evaluate this derivation, it failed because the SHA256 sum did not match. When I updated it, the build failed because files that were needed were missing. I removed the `sparseCheckout` line and things built just fine.

The way Nix handles caching, I believe it computes a name + hash and then if that exists in the store, it won't even check to see if it's valid; it can't really anyway, without defeating the purpose of caching. So it's very possible to accidentally use an old hash after changing a field and wrongly think that it worked, because whatever you changed did not wind up changing the name.

In the future, whenever you change things that should change the hash, avoid this by replacing the hash with `lib.fakeHash` or `lib.fakeSha256`, like this:
```nix
    sha256 = lib.fakeHash;
```
then, when Nix runs, it will tell you the correct hash, which you can then paste into your derivation.

But, in this case, the `sparseCheckout` just doesn't work, because somehow the CLI of owmods seems to require bits from the GUI. So in this case, removing `sparseCheckout` should be enough, and the hash will match up in that case.
