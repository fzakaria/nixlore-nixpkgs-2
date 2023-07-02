From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ko: 0.13.0 -> 0.14.1
Date: Sun, 02 Jul 2023 02:39:25 +0000
Message-ID: <241002.rc1249123374@nixpkgs.nixlore.dev>
In-Reply-To: <241002.patch.19f921ccdb3d@nixpkgs.nixlore.dev>
References: <241002@nixpkgs.nixlore.dev> <241002.patch.19f921ccdb3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241002#discussion_r1249123374
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ko/default.nix b/pkgs/development/tools/ko/default.nix
> @@ -7,16 +7,20 @@
> [...]
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-jBysfeoZ9W94c07xFODBASrWGJbZRHsUODfEul9f4Ug=";
>    };
>  
> -  vendorSha256 = null;
> +  patches = [
> +    ./skip-failing-tests.patch
> +  ];

this worked for me

```suggestion
  checkFlags = [
    # requires docker daemon
    "-skip=TestNewPublisherCanPublish"
  ];
```

ideally it should be below ldflags, but github doesn't let me review there
