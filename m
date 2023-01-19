From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo: 1.18.0-rc1-1 -> 1.18.2-0
Date: Thu, 19 Jan 2023 14:10:43 +0000
Message-ID: <208623.rc1081316189@nixpkgs.nixlore.dev>
In-Reply-To: <208623.rc1062991160@nixpkgs.nixlore.dev>
References: <208623@nixpkgs.nixlore.dev> <208623.rc1062991160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208623#discussion_r1081316189
X-GitHub-Login: SuperSandro2000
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

Did you try to use the correct type when concatenating?
