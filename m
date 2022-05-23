From: "j4m3s-s" <j4m3s-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openvpn3: refactor the build
Date: Mon, 23 May 2022 09:24:09 +0000
Message-ID: <173937.rc879217911@nixpkgs.nixlore.dev>
In-Reply-To: <173937.rc878836647@nixpkgs.nixlore.dev>
References: <173937@nixpkgs.nixlore.dev> <173937.rc878836647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173937#discussion_r879217911
X-GitHub-Login: j4m3s-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openvpn3/default.nix b/pkgs/tools/networking/openvpn3/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +    rm -r ./vendor/googletest
> +    cp -r ${gtest.src} ./vendor/googletest
> +    rm -r ./openvpn3-core
> +    cp -r ${openvpn3-core} ./openvpn3-core
> +
> +    chmod -R +w ./.
> +    patchShebangs .
> +    echo "3.git:HEAD:c4fa5a69" > openvpn3-core-version

I agree using 17_beta plus a patch seems better. (And if you can add a comment saying that the patch may be removed once 18_beta is released if it can be removed)
