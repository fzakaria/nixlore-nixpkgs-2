From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa: fix cross compilation to x86_64
Date: Fri, 20 Oct 2023 08:11:53 +0000
Message-ID: <233628.rc1366629479@nixpkgs.nixlore.dev>
In-Reply-To: <233628.rc1365597541@nixpkgs.nixlore.dev>
References: <233628@nixpkgs.nixlore.dev> <233628.rc1365597541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233628#discussion_r1366629479
X-GitHub-Login: alyssais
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

Done, but that meant it could be moved out of the `inherit` altogether, so I did.
