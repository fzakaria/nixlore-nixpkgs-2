From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_teams-for-linux:_1.0.53_=E2=86=92_1.0.59,_add_u?= =?utf-8?q?pdateScript?=
Date: Wed, 12 Apr 2023 23:40:57 +0000
Message-ID: <222440.rc1164765634@nixpkgs.nixlore.dev>
In-Reply-To: <222440.rc1164742952@nixpkgs.nixlore.dev>
References: <222440@nixpkgs.nixlore.dev> <222440.rc1164742952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222440#discussion_r1164765634
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/teams-for-linux/update.sh b/pkgs/applications/networking/instant-messengers/teams-for-linux/update.sh
> @@ -0,0 +1,50 @@
> [...]
> +
> +nixeval() {
> +    nix --extra-experimental-features nix-command eval --json --impure -f "$nixpkgs" "$1" | jq -r .
> +}
> +
> +vendorhash() {
> +    (nix --extra-experimental-features nix-command build --impure --argstr nixpkgs "$nixpkgs" --argstr attr "$1" --expr '{ nixpkgs, attr }: let pkgs = import nixpkgs {}; in with pkgs.lib; (getAttrFromPath (splitString "." attr) pkgs).overrideAttrs (attrs: { outputHash = fakeHash; })' --no-link 2>&1 >/dev/null | tail -n3 | grep -F got: | cut -d: -f2- | stripwhitespace) 2>/dev/null || true
> +}

Yeah this one's a bit of a special one since it's not using any standard Yarn builder atm and we would have to just tell it that a package having `.offlineCache` means Yarn (which is a reasonably strong convention but isn't 100% consistent for packages like this since it's not a standard builder)

Once we have `buildYarnPackage` though (#210814) we'll add support for it and `yarnDeps` in `nix-update`
