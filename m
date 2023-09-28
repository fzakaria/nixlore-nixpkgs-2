From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome/xkb-settings: init
Date: Thu, 28 Sep 2023 13:32:17 +0000
Message-ID: <257837.rc1340164609@nixpkgs.nixlore.dev>
In-Reply-To: <257837.patch.3e32c392d477@nixpkgs.nixlore.dev>
References: <257837@nixpkgs.nixlore.dev> <257837.patch.3e32c392d477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257837#discussion_r1340164609
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome/xkb-settings.nix b/nixos/modules/services/desktops/gnome/xkb-settings.nix
> @@ -0,0 +1,91 @@
> [...]
> +    ];
> +
> +    programs = {
> +      dconf = {
> +        profiles = {
> +          user = {
> +            databases = [
> +              {

However, since databases are anonymous, it is not possible to easily add other X-incompatible items – for example, I would like to have:

```nix
(lib.gvariant.mkTuple [
  "ibus"
  "mozc-jp"
])
```

We could add `gnome.keyboard.layouts` option that would also be merged into this but that is not really suitable for multi-user systems. So maybe home-manager is really the proper place for this.
