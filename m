From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qownnotes: add darwin support
Date: Mon, 09 Jan 2023 14:44:20 +0000
Message-ID: <208752.rc1064717137@nixpkgs.nixlore.dev>
In-Reply-To: <208752.patch.6d934670db8a@nixpkgs.nixlore.dev>
References: <208752@nixpkgs.nixlore.dev> <208752.patch.6d934670db8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208752#discussion_r1064717137
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/qownnotes/default.nix b/pkgs/applications/office/qownnotes/default.nix
> @@ -1,29 +1,66 @@
> [...]
> +    qtx11extras
> +    qtxmlpatterns
> +  ] ++ lib.optionals stdenv.isLinux [ qtwayland ];
> +
> +  postInstall =
> +  # Create a lowercase symlink for Linux
> +  lib.optionalString stdenv.isLinux ''
> +    ln -s $out/bin/${appname} $out/bin/${pname}

```suggestion
  # Create a lowercase symlink for Linux
  postInstall = lib.optionalString stdenv.isLinux ''
    ln -s $out/bin/${appname} $out/bin/${pname}
```
