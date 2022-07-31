From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdiskmark: init at 2.3.0
Date: Sun, 31 Jul 2022 21:21:23 +0000
Message-ID: <181605.rc934040884@nixpkgs.nixlore.dev>
In-Reply-To: <181605.patch.4a5bc261380e@nixpkgs.nixlore.dev>
References: <181605@nixpkgs.nixlore.dev> <181605.patch.4a5bc261380e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181605#discussion_r934040884
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/kdiskmark/default.nix b/pkgs/tools/filesystems/kdiskmark/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    extra-cmake-modules
> +    kauth
> +  ];
> +
> +  postInstall = ''
> +    # so that kdiskmark can be used as unpriviledged user even on non-kde
> +    # (where kauth is not in environment.systemPackages)
> +    ln -s ${kauth}/share/dbus-1/system.d/org.kde.kf5auth.conf $out/share/dbus-1/system.d/00-kdiskmark-needs-org.kde.kf5auth.conf

If other packages share the same issue with `kauth` on non-kde desktop environments, it might be worth doing this in `kauth`'s setup hook instead, so that other packages can benefit from it as well.

Not sure if that's the case though, this isn't a blocker for this PR.
