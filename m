From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] add xfce-polkit
Date: Tue, 27 Jun 2023 12:59:46 +0000
Message-ID: <240110.rc1243695975@nixpkgs.nixlore.dev>
In-Reply-To: <240110.patch.093b24893f91@nixpkgs.nixlore.dev>
References: <240110@nixpkgs.nixlore.dev> <240110.patch.093b24893f91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240110#discussion_r1243695975
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/core/xfce-polkit/default.nix b/pkgs/desktops/xfce/core/xfce-polkit/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://github.com/ncopa/${pname}/releases/download/v${version}/${pname}-${version}.tar.gz";
> +    sha256 = "sha256-Vk5WaoPC3V/CGZSB3rVoQnl/776YXU5VIZusvrVz8jo=";
> +  };
> +
> +  nativeBuildInputs = [
> +    glib

We put `glib` in `nativeBuildInputs` mostly because we need to run e.g. `glib-compile-resources` when building, is that the case here?
