From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obex-data-server: enable strictDeps
Date: Fri, 10 Mar 2023 07:45:39 +0000
Message-ID: <219416.rc1132043694@nixpkgs.nixlore.dev>
In-Reply-To: <219416.rc1129322548@nixpkgs.nixlore.dev>
References: <219416@nixpkgs.nixlore.dev> <219416.rc1129322548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219416#discussion_r1132043694
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/bluetooth/obex-data-server/default.nix b/pkgs/tools/bluetooth/obex-data-server/default.nix
> @@ -9,7 +9,8 @@ stdenv.mkDerivation rec {
>      sha256 = "0kq940wqs9j8qjnl58d6l3zhx0jaszci356xprx23l6nvdfld6dk";
>    };
>  
> -  nativeBuildInputs = [ pkg-config ];
> +  strictDeps = true;
> +  nativeBuildInputs = [ pkg-config dbus-glib ];
>    buildInputs = [ libusb-compat-0_1 glib dbus-glib bluez openobex dbus ];

Thanks for the review!
dbus-glib is required in nativeBuildInputs for dbus-binding-tool. I just added a comment.
