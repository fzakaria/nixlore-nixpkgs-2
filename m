From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add easystroke to available packages
Date: Wed, 30 Jun 2021 00:31:12 +0000
Message-ID: <128513.rc661049242@nixpkgs.nixlore.dev>
In-Reply-To: <128513.patch.868b3d05b113@nixpkgs.nixlore.dev>
References: <128513@nixpkgs.nixlore.dev> <128513.patch.868b3d05b113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128513#discussion_r661049242
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/easystroke/default.nix b/pkgs/applications/misc/easystroke/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "easystroke";
> +  version = "patched-2018-12-05";
> +  src = fetchTarball {
> +    url = "https://github.com/thjaeger/easystroke/archive/refs/tags/0.6.0.tar.gz";
> +    sha256 = "0kgzmwxqgbq3cgp2rvj09j9rk6h7ynbibim4mins3wzalgwy68dv";
> +  };
> +  nativeBuildInputs = [ gnutar bzip2 gnumake boost.dev gtkmm3.dev dbus-glib.dev pkg-config git xorg.xorgserver.dev ];

```suggestion
  nativeBuildInputs = [ boost gtkmm3 dbus-glib.dev pkg-config git xorg.xorgserver ];
```
Why do we need git?
Most removed are in stdenv.
If any of those require only the headers they need to move to buildInputs.
