From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openvpn3: refactor the build
Date: Thu, 02 Jun 2022 20:31:34 +0000
Message-ID: <173937.rc888388701@nixpkgs.nixlore.dev>
In-Reply-To: <173937.rc888274465@nixpkgs.nixlore.dev>
References: <173937@nixpkgs.nixlore.dev> <173937.rc888274465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173937#discussion_r888388701
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openvpn3/default.nix b/pkgs/tools/networking/openvpn3/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace ./update-version-m4.sh --replace 'VERSION="$(git describe --always --tags)"' "VERSION=v${version}"
> +    ./update-version-m4.sh
> +
> +    rm -r ./vendor/googletest
> +    cp -r ${gtest.src} ./vendor/googletest
> +    rm -r ./openvpn3-core
> +    cp -r ${openvpn3-core} ./openvpn3-core

Was just an idea. If it does not work for googletest we can fallback to cp there.
