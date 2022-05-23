From: "j4m3s-s" <j4m3s-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openvpn3: refactor the build
Date: Mon, 23 May 2022 08:30:27 +0000
Message-ID: <173937.rc879164491@nixpkgs.nixlore.dev>
In-Reply-To: <173937.rc878836647@nixpkgs.nixlore.dev>
References: <173937@nixpkgs.nixlore.dev> <173937.rc878836647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173937#discussion_r879164491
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

I'm not sure to understand you here. How is this fragile ?
I prefer having the comment so that if someone else updates your derivation (which may happen pretty easily with the updates bots we have on nixpkgs), the human verifying the diff sees that it's missing something.
