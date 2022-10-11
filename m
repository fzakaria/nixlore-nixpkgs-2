From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxsqlite3: 4.8.2 -> 4.9.0
Date: Tue, 11 Oct 2022 00:08:32 +0000
Message-ID: <195011.rc991713620@nixpkgs.nixlore.dev>
In-Reply-To: <195011.patch.f1f98cc18fd0@nixpkgs.nixlore.dev>
References: <195011@nixpkgs.nixlore.dev> <195011.patch.f1f98cc18fd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195011#discussion_r991713620
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wxsqlite3/default.nix b/pkgs/development/libraries/wxsqlite3/default.nix
> @@ -8,25 +8,23 @@
> [...]
>  
>    nativeBuildInputs = [ autoreconfHook ];
>  
> -  buildInputs = [ sqlite ]
> -    ++ lib.optionals (!stdenv.isDarwin) [ wxGTK ]
> -    ++ lib.optionals (stdenv.isDarwin) [ Cocoa setfile rez derez wxmac ];
> +  buildInputs = [ sqlite wxGTK ]
> +    ++ lib.optionals (stdenv.isDarwin) [ Cocoa setfile rez derez ];

```suggestion
    ++ lib.optionals stdenv.isDarwin [ Cocoa setfile rez derez ];
```
