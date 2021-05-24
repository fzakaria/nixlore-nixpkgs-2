From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: enable pie
Date: Mon, 24 May 2021 00:44:27 +0000
Message-ID: <124188.rc637626842@nixpkgs.nixlore.dev>
In-Reply-To: <124188.patch.f28679ed29c6@nixpkgs.nixlore.dev>
References: <124188@nixpkgs.nixlore.dev> <124188.patch.f28679ed29c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124188#discussion_r637626842
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
> @@ -33,6 +33,8 @@ let
>        inherit sha256;
>      };
>  
> +    hardeningEnable = [ "pie" ];

it fails on Darwin
```suggestion
    hardeningEnable = lib.optionals (!stdenv.isDarwin) [ "pie" ];
```

btw, this PR should target staging
