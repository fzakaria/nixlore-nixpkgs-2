From: "f2k1de" <f2k1de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongodb-5_0: 5.0.7 -> 5.0.18
Date: Sun, 18 Jun 2023 08:14:16 +0000
Message-ID: <232301.rc1233224984@nixpkgs.nixlore.dev>
In-Reply-To: <232301.rc1224687267@nixpkgs.nixlore.dev>
References: <232301@nixpkgs.nixlore.dev> <232301.rc1224687267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232301#discussion_r1233224984
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/5.0.nix b/pkgs/servers/nosql/mongodb/5.0.nix
> @@ -6,22 +6,24 @@ let
> [...]
> -    };
> +      patches = [ ./fix-build-with-boost-1.79-5_0-darwin.patch ];
> +    }
> +  else {};
>  in
>  buildMongoDB {
>    version = variants.version;
>    sha256 = variants.sha256;

not a fan of too much short inherits. this is not long enough to make it more readable this way imho.
