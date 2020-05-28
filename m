From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadd-notification-center: init at 1.7.2
Date: Thu, 28 May 2020 18:37:05 +0000
Message-ID: <89118.rc432041683@nixpkgs.nixlore.dev>
In-Reply-To: <89118@nixpkgs.nixlore.dev>
References: <89118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89118#discussion_r432041683
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/linux-notification-center/default.nix b/pkgs/applications/misc/linux-notification-center/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  meta = with lib; {
> +    description = "A notification daemon/center for linux";
> +    homepage = https://github.com/phuhl/linux_notification_center;
> +    license = licenses.bsd3;
> +    maintainers = [ maintainers.pacman99 ];
> +    platforms = platforms.linux;
> +  };
> +}

```suggestion
{ stdenv
, fetchurl
, autoPatchelfHook
, gtk3
, gobject-introspection
, libxml2
}:

let
  version = "1.7.2";
  dbusService = fetchurl {
    url = "https://github.com/phuhl/linux_notification_center/raw/${version}/com.ph-uhl.deadd.notification.service.in";
    sha256 = "0jvmi1c98hm8x1x7kw9ws0nbf4y56yy44c3bqm6rjj4lrm89l83s";
  };
in
stdenv.mkDerivation rec {
  inherit version;
  pname = "linux-notification-center";

  src = fetchurl {
    url = "https://github.com/phuhl/linux_notification_center/releases/download/${version}/deadd-notification-center";
    sha256 = "13f15slkjiw2n5dnqj13dprhqm3nf1k11jqaqda379yhgygyp9zm";
  };

  dontUnpack = true;

  nativeBuildInputs = [ autoPatchelfHook ];

  buildInputs = [
    gtk3
    gobject-introspection
    libxml2
  ];

  installPhase = ''
    mkdir -p $out/bin $out/share/dbus-1/services
    cp $src $out/bin/deadd-notification-center
    chmod +x $out/bin/deadd-notification-center
    sed "s|##PREFIX##|$out|g" ${dbusService} > $out/share/dbus-1/services/com.ph-uhl.deadd.notification.service 
  '';

  meta = with stdenv.lib; {
    description = "A haskell-written notification center for users that like a desktop with style";
    homepage = "https://github.com/phuhl/linux_notification_center";
    license = licenses.bsd3;
    maintainers = [ maintainers.pacman99 ];
    platforms = platforms.linux;
  };
}
```

Here are a couple fixes for this current binary release version:

* version the `...service.in` file
* do both mkdir in one command
* just use `stdenv` dont also import `lib`
* quote the url in homepage
