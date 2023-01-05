From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo: 1.18.0-rc1-1 -> 1.18.2-0
Date: Thu, 05 Jan 2023 23:54:38 +0000
Message-ID: <208623.rc1062991160@nixpkgs.nixlore.dev>
In-Reply-To: <208623.patch.ea5910f66cdc@nixpkgs.nixlore.dev>
References: <208623@nixpkgs.nixlore.dev> <208623.patch.ea5910f66cdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208623#discussion_r1062991160
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/forgejo/default.nix b/pkgs/applications/version-management/forgejo/default.nix
> @@ -1,16 +1,32 @@
> [...]
> +      tagsString = lib.concatStringsSep " " tags;
> +    in
> +    ''
> +      export buildFlagsArray=(
> +        -tags="${tagsString}"
> +        -ldflags='-X "main.Version=${version}" -X "main.Tags=${tagsString}"'
> +      )
> +    '';

`ldflags` and `tags` are canonically provided via attr:
```suggestion
ldflags = [
  "-X main.Version=${version}"
  "-X main.Tags=${lib.concatStringsSep " " tags}"
];

tags = lib.optional pamSupport [ "pam" ]
  ++ lib.optional sqliteSupport [ "sqlite" "sqlite_unlock_notify" ];
```
