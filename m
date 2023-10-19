From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa: fix cross compilation to x86_64
Date: Thu, 19 Oct 2023 14:00:08 +0000
Message-ID: <233628.rc1365597541@nixpkgs.nixlore.dev>
In-Reply-To: <233628.patch.9bc04e4eeb71@nixpkgs.nixlore.dev>
References: <233628@nixpkgs.nixlore.dev> <233628.patch.9bc04e4eeb71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233628#discussion_r1365597541
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -159,10 +159,112 @@ rec {
>          ({
>            linux-kernel = args.linux-kernel or {};
>            gcc = args.gcc or {};
> +
> +          # TODO: remove after 23.05 is EOL, with an error pointing to the rust.* attrs.
>            rustc = args.rustc or {};
>          } // platforms.select final)
>          linux-kernel gcc rustc;

`platforms.select` currently never returns any `rustc`, so I don't think we need this like this.
```suggestion
        ({
          linux-kernel = args.linux-kernel or {};
          gcc = args.gcc or {};
        } // platforms.select final)
        linux-kernel gcc;

        # TODO: remove after 23.05 is EOL, with an error pointing to the rust.* attrs.
        rustc = args.rustc or {};
```
