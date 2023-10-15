From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lomiri.lomiri-ui-toolkit: init at 1.3.5011
Date: Sun, 15 Oct 2023 03:42:07 +0000
Message-ID: <241717.rc1359750051@nixpkgs.nixlore.dev>
In-Reply-To: <241717.patch.55af41414af9@nixpkgs.nixlore.dev>
References: <241717@nixpkgs.nixlore.dev> <241717.patch.55af41414af9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241717#discussion_r1359750051
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix b/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix
> @@ -0,0 +1,337 @@
> [...]
> +    for pcFile in Lomiri{Gestures,Metrics,Toolkit}.pc; do
> +      substituteInPlace $out/lib/pkgconfig/$pcFile \
> +        --replace "${lib.getLib qtbase}/lib" "\''${prefix}/lib" \
> +        --replace "${lib.getDev qtbase}/include" "\''${prefix}/include"
> +    done
> +
> +    # These are all dev-related tools, but declaring a bin output also moves around the QML modules
> +    moveToOutput "bin" "$dev"

I don't really know why you are doing this, but I'm also not familiar with the dev output.
