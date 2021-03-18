From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5.qtwebengine: 5.15.2 -> 5.15.3
Date: Thu, 18 Mar 2021 21:52:31 +0000
Message-ID: <116724.rc597267125@nixpkgs.nixlore.dev>
In-Reply-To: <116724.rc596821122@nixpkgs.nixlore.dev>
References: <116724@nixpkgs.nixlore.dev> <116724.rc596821122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116724#discussion_r597267125
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
> @@ -48,6 +48,35 @@ let
> [...]
> +          sha256 = "19l1i4sk3pvnwbvz5s97jchqawfz8k1xmjza29bgvkp1zz96r0jx";
> +          inherit rev branchName;
> +          leaveDotGit = true;
> +        };
> +
> +        postUnpack = ''
> +          # Set Chromium branch
> +          git submodule set-branch --branch 87-based src/3rdparty

I was wondering about this as well. Are we sure it will always give the same result?
