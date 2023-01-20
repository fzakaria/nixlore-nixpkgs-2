From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo: 1.18.0-rc1-1 -> 1.18.2-0
Date: Fri, 20 Jan 2023 23:39:52 +0000
Message-ID: <208623.rc1083140927@nixpkgs.nixlore.dev>
In-Reply-To: <208623.rc1082511178@nixpkgs.nixlore.dev>
References: <208623@nixpkgs.nixlore.dev> <208623.rc1082511178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208623#discussion_r1083140927
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/forgejo/default.nix b/pkgs/applications/version-management/forgejo/default.nix
> @@ -1,25 +1,72 @@
> [...]
>    '';
>  
> +  preBuild = ''
> +    export buildFlagsArray=(
> +      -tags="${tagsString}"
> +      -ldflags='-X "main.Version=${version}" -X "main.Tags=${tagsString}"'
> +    )
> +  '';

Use
```suggestion
  tags = lib.optional pamSupport "pam"
    ++ lib.optionals sqliteSupport [ "sqlite" "sqlite_unlock_notify" ];

  ldflags = [
    "-X main.Version=${version}"
    "-X 'main.Tags=${lib.concatStringsSep " " tags}'"
  ];
```
instead.
Note the `lib.optionals` and single quotes `'` in `"-X 'main.Tags=${lib.concatStringsSep " " tags}'"`

```
❯ nix-build -A forgejo
/nix/store/k818d0m46hc380cclhdrp0sfkyi414hc-forgejo-1.18.2-0
❯ ./result/bin/gitea --version
Gitea version 1.18.2-0 built with go1.19.4 : pam, sqlite, sqlite_unlock_notify
```
