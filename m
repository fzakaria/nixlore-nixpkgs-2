From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espanso: 0.7.3 -> 2.1.8
Date: Thu, 23 Mar 2023 16:56:18 +0000
Message-ID: <208949.rc1146494329@nixpkgs.nixlore.dev>
In-Reply-To: <208949.patch.1aeffd01a61d@nixpkgs.nixlore.dev>
References: <208949@nixpkgs.nixlore.dev> <208949.patch.1aeffd01a61d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208949#discussion_r1146494329
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/espanso/default.nix b/pkgs/applications/office/espanso/default.nix
> @@ -1,69 +1,89 @@
> [...]
>      extra-cmake-modules
>      pkg-config
>      makeWrapper
> +    cargo-make
> +    wxGTK32
>    ];
>  
> +  NO_X11 = lib.optionals waylandSupport "true";

Shouldn't this be


```suggestion
  env.NO_X11 = lib.boolToString waylandSupport;
```

?
