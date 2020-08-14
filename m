From: "ingenieroariel" <ingenieroariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hasura: 1.2.1 -> 1.3.1-beta.1
Date: Fri, 14 Aug 2020 14:31:08 +0000
Message-ID: <95369.c674103128@nixpkgs.nixlore.dev>
In-Reply-To: <95369@nixpkgs.nixlore.dev>
References: <95369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95369#issuecomment-674103128
X-GitHub-Login: ingenieroariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am happy to put the work to package it differently, what I did at first was just understand what @offlinehacker had done and update it to latest GHC and Hasura. The dance to get the packages just right is very finicky so there would have to be some exceptions where we pull different versions from Hackage to not need to alter Hasura itself.

Here are a few specific examples:

1. optics-core, the version we get by default is not useful for Hasura, but currently nixpkgs also has `optics-core_0_3_0_1` and we were able to do something like:

`optics-core = super.optics-core_0_3_0_1;`

2. cron, the version we get by default is not useful for Hasura, if we update it nixpkgs wide then other things could break, so we created a local file `cron.nix` with
```
mkDerivation {
  pname = "cron";
  version = "0.7.0";
  sha256 = "sha256-pc1Ixv0RlDCqj70FllSAbw85FkLfA1FtmzAh369YEjk=";
  ...
}
```
and then used it like:
`cron = self.callPackage ./cron.nix { };`

3. The package was specifying bounds but it really wasn't necessary since it compiled with the newer ones:
`superbuffer = dontCheck (doJailbreak (unmarkBroken super.superbuffer));`

Notice that this uses the advanced machinery already in Nixpkgs for Haskell (all credit goes to the original author) so it is not necessarily reinventing the wheel, but I do agree that it would be better to do away with the `cron.nix` pattern if we can find a better way to override just version numbers, I just need some direction.
