From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenvAdapters: fix condition
Date: Thu, 20 Jul 2023 15:36:07 +0000
Message-ID: <244403.rc1269645575@nixpkgs.nixlore.dev>
In-Reply-To: <244403.rc1268613031@nixpkgs.nixlore.dev>
References: <244403@nixpkgs.nixlore.dev> <244403.rc1268613031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244403#discussion_r1269645575
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -121,9 +121,6 @@ rec {
>      # Apple does not provide a static version of libSystem or crt0.o
>      # So we can’t build static binaries without extensive hacks.
>      ++ lib.optional (!stdenv.hostPlatform.isDarwin) makeStaticBinaries
> -
> -    # Glibc doesn’t come with static runtimes by default.

> was added in https://github.com/NixOS/nixpkgs/commit/3c36dccd7ca4bcc3a3899e794864780dc7a4ce8c and has ben unused since
makeStaticBinaries already adds glibc.static

Please write commit message bodies as proper sentences: capitalize first word and finish with a period.
