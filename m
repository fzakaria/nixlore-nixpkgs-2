From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5.qtwebengine: 5.15.2 -> 5.15.3
Date: Mon, 22 Mar 2021 20:36:08 +0000
Message-ID: <116724.rc599056119@nixpkgs.nixlore.dev>
In-Reply-To: <116724.rc596837803@nixpkgs.nixlore.dev>
References: <116724@nixpkgs.nixlore.dev> <116724.rc596837803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116724#discussion_r599056119
X-GitHub-Login: SuperSandro2000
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

Why do we require the branch name? revs are unique over all branches.
