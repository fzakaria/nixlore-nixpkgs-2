From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-workspace: add systementry sessionmanagement patch
Date: Sun, 04 Oct 2020 23:32:33 +0000
Message-ID: <99582.rc499300451@nixpkgs.nixlore.dev>
In-Reply-To: <99582.patch.a054b43e8d4b@nixpkgs.nixlore.dev>
References: <99582@nixpkgs.nixlore.dev> <99582.patch.a054b43e8d4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99582#discussion_r499300451
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/plasma-workspace/default.nix b/pkgs/desktops/plasma-5/plasma-workspace/default.nix
> @@ -46,6 +46,18 @@ mkDerivation {
> [...]
> +      # See https://github.com/NixOS/nixpkgs/issues/98141 for more
> +      # details.
> +      # /!\ Remove this patch for version >= v5.19.90
> +      fetchpatch {
> +      name = "0003-port-systementry-to-sessionmanagement-api.patch";
> +      url = "https://invent.kde.org/plasma/plasma-workspace/-/commit/05414ed58d43d87d907326636faac53ae2e7bd60.patch";
> +      sha256 = "16izfcwxjkdn99j777ywjkzl01iyl542h4hpsbpkckccj7hz8sin";
> +    })

This may be hacky since there's not a good "Qt source of truth", but would we be able to conditionally disable this, something like:
```
] ++ lib.optional (lib.versionOlder qtquickcontrols.version "5.19") [
  <patch>
 ];
```
