From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openvpn3: refactor the build
Date: Sun, 22 May 2022 16:52:41 +0000
Message-ID: <173937.rc878898233@nixpkgs.nixlore.dev>
In-Reply-To: <173937.rc878836647@nixpkgs.nixlore.dev>
References: <173937@nixpkgs.nixlore.dev> <173937.rc878836647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173937#discussion_r878898233
X-GitHub-Login: KFearsoff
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

Fair point. I've tested it again and noticed that my derivation doesn't have correct versions, mostly. It still builds and works, but it's a fragile system that is prone to dying once the update rolls out, so I'll try to enter the version properly.
