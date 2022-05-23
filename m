From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openvpn3: refactor the build
Date: Mon, 23 May 2022 09:11:30 +0000
Message-ID: <173937.rc879205410@nixpkgs.nixlore.dev>
In-Reply-To: <173937.rc878836647@nixpkgs.nixlore.dev>
References: <173937@nixpkgs.nixlore.dev> <173937.rc878836647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173937#discussion_r879205410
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

About "fragile", I was referring to the fact that it is done by hand. The version setting should really be automated, which is a bit of a pain in this case.
I've worked on it for a bit and discovered another approach. We can actually build `v17_beta` instead of `master`, and then just backport a crucial commit with a patch. I think that makes more sense.
Should I submit those changes in a different commit, or should I amend the commit and force push?
