From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] usb-reset: init at 0.3
Date: Mon, 05 Jul 2021 23:32:32 +0000
Message-ID: <129296.rc664155203@nixpkgs.nixlore.dev>
In-Reply-To: <129296.rc664031950@nixpkgs.nixlore.dev>
References: <129296@nixpkgs.nixlore.dev> <129296.rc664031950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129296#discussion_r664155203
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/usb-reset/default.nix b/pkgs/applications/misc/usb-reset/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace Makefile \
> +      --replace /usr/include/libusb-1.0 \
> +        ${libusb1.dev}/include/libusb-1.0
> +  '';
> +
> +  makeFlags = [ "DESTDIR=${placeholder "out"}" "prefix=" ];

just a note:
while you can get away with this on something as trivial as this
forcing changes onto my branch and leaving me <1h to object to that
feels a bit authoritarian

(i'd have taken and squashed your suggestion if i was available at the time)
