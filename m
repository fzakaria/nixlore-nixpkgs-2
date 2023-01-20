From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo: 1.18.0-rc1-1 -> 1.18.2-0
Date: Fri, 20 Jan 2023 14:18:48 +0000
Message-ID: <208623.rc1082599030@nixpkgs.nixlore.dev>
In-Reply-To: <208623.rc1082511178@nixpkgs.nixlore.dev>
References: <208623@nixpkgs.nixlore.dev> <208623.rc1082511178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208623#discussion_r1082599030
X-GitHub-Login: Izorkin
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

Error build:
```
Building subPackage code.gitea.io/gitea
cannot find package "sqlite_unlock_notify" in any of:
        /nix/store/x4p5yg47ai209jin1phhj4fc2iw3b5ix-go-1.19.4/share/go/src/sqlite_unlock_notify (from $GOROOT)
        /build/go/src/sqlite_unlock_notify (from $GOPATH)
cannot find package "-ldflags=-X main.Version=1.18.2-0 -X main.Tags=pam sqlite sqlite_unlock_notify" in any of:
        /nix/store/x4p5yg47ai209jin1phhj4fc2iw3b5ix-go-1.19.4/share/go/src/-ldflags=-X main.Version=1.18.2-0 -X main.Tags=pam sqlite sqlite_unlock_notify (from $GOROOT)
        /build/go/src/-ldflags=-X main.Version=1.18.2-0 -X main.Tags=pam sqlite sqlite_unlock_notify (from $GOPATH)
cannot find package "-p" in any of:
        /nix/store/x4p5yg47ai209jin1phhj4fc2iw3b5ix-go-1.19.4/share/go/src/-p (from $GOROOT)
        /build/go/src/-p (from $GOPATH)
cannot find package "32" in any of:
        /nix/store/x4p5yg47ai209jin1phhj4fc2iw3b5ix-go-1.19.4/share/go/src/32 (from $GOROOT)
        /build/go/src/32 (from $GOPATH)

```
