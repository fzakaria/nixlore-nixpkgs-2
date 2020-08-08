From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libhugetlbfs: init at 2.22
Date: Sat, 08 Aug 2020 12:36:36 +0000
Message-ID: <93888.rc467461034@nixpkgs.nixlore.dev>
In-Reply-To: <93888.rc460501661@nixpkgs.nixlore.dev>
References: <93888@nixpkgs.nixlore.dev> <93888.rc460501661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93888#discussion_r467461034
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libhugetlbfs/default.nix b/pkgs/development/libraries/libhugetlbfs/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  buildPhase = ''
> +    # Default target builds tests as well, and the tests want a static
> +    # libc.
> +    make libs tools $makeFlags
> +  '';
> +
> +  installPhase = ''
> +    make install install-docs $makeFlags

You would use `pkg.overrideAttrs (attrs: {postInstall = (attrs.postInstall or "") + ''foo'';})`. I keep recommending adding hooks because I have seen their lack of confuse nixpkgs users several times. Granted, nine times out of ten it was about `fixupPhase` hooks, but `installPhase` was there too. I think consistency is useful for reducing the amount of head scratchers.
