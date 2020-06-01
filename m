From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Problematic behavior of `buildGoModule` in conjunction with `vendorSha256`
Date: Mon, 01 Jun 2020 14:57:54 +0000
Message-ID: <89310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89310
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I figured that it may be better to move further discussion about the recent `buildGoModule`-changes (https://github.com/NixOS/nixpkgs/pull/86376#issuecomment-632759937) to a new issue.

I see the following problems with the switch to `-mod=vendor`:

* A lot of packages[1] now have to override dependencies using `overrideModAttrs`. In my opinion this is a serious regression since we now push the task of solving dependency problems to our package maintainers, previously the build-script was able to do this automatically.

* I also don't understand why those huge `vendor.patch`-files are needed, in that case I think that it's even easier to just use a generated `deps.nix`. To be fair, this seems to be only relevant for `documize-community` atm where I was able to remove it during the last update[2].

I'd like to know why those hacks are even needed and discuss about better alternatives (AFAICS `modSha256` will be removed in the upcoming release and we now seem to prefer `buildGoModule` over `buildGoPackage`).

Also relevant: #86282, #89128, #52469 & #84826

**Notify folks who are probably interested/involved into this topic**

cc @Mic92 @c00w @nlewo  @zimbatm @doronbehar @kalbasit @emilazy 

-----

[1] When grepping for `overrideModAttrs`, I found the following packages:
  * `mautrix-whatsapp`
  * `tailscale`
  * `blockbook`
  * `go-ethereum`
  * `gobetween`
  * `tinygo`
  * `saml2aws`
  * `hugo`
  * `aerc`

[2] 7857634d3feb4a98720630cb8ba232ea8b65930a

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89310
