From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5.qtwebengine: 5.15.2 -> 5.15.3
Date: Thu, 18 Mar 2021 13:10:38 +0000
Message-ID: <116724.rc596852621@nixpkgs.nixlore.dev>
In-Reply-To: <116724.rc596837803@nixpkgs.nixlore.dev>
References: <116724@nixpkgs.nixlore.dev> <116724.rc596837803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116724#discussion_r596852621
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
> @@ -48,6 +48,35 @@ let
> [...]
> +        version = "${branchName}-${lib.substring 0 8 rev}";
> +
> +        src = fetchgit {
> +          url = "https://github.com/qt/qtwebengine.git";
> +          sha256 = "19l1i4sk3pvnwbvz5s97jchqawfz8k1xmjza29bgvkp1zz96r0jx";
> +          inherit rev branchName;
> +          leaveDotGit = true;
> +        };

It doesn't support `branchName`, besides it's just calling fetchgit indirectly in this case.
