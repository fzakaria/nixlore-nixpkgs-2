From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5.qtwebengine: 5.15.2 -> 5.15.3
Date: Thu, 18 Mar 2021 12:27:55 +0000
Message-ID: <116724.rc596821122@nixpkgs.nixlore.dev>
In-Reply-To: <116724.patch.506641394a41@nixpkgs.nixlore.dev>
References: <116724@nixpkgs.nixlore.dev> <116724.patch.506641394a41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116724#discussion_r596821122
X-GitHub-Login: dotlambda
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

Wouldn't an update to that branch make us have to change the hash?
