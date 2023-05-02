From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cbqn: 2023-02-01 -> 0.2.0
Date: Tue, 02 May 2023 12:24:32 +0000
Message-ID: <229433.rc1182476618@nixpkgs.nixlore.dev>
In-Reply-To: <229433.rc1182364140@nixpkgs.nixlore.dev>
References: <229433@nixpkgs.nixlore.dev> <229433.rc1182364140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229433#discussion_r1182476618
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bqn/cbqn/cbqn-bytecode.nix b/pkgs/development/interpreters/bqn/cbqn/cbqn-bytecode.nix
> @@ -5,13 +5,13 @@
>  
>  stdenvNoCC.mkDerivation {
>    pname = "cbqn-bytecode";
> -  version = "unstable-2023-01-27";
> +  version = "unstable-2023-04-19";

Also, how exactly this will mismatch? Is this a serious argument?
 
- Ofborg will build both "atomically"; there is no risk of mismatch

- When merged, the end users will see the ending result "atomically", not the intermediary steps; there is no risk of mismatch

- cbqn-bytecode is an opaque, precomputed bytecode that requires no compilation; indeed it does use `stdenvNoCC`

- It is not uncommon to include multiple commits in a same PR. Indeed this is the typical practice when a program requires a NixOS module and a test suite. Example: kavita PR https://github.com/NixOS/nixpkgs/pull/228002

- If the "atomic jumbo commit" made sense, then cimg, gmic and gmic-qt should be a jumbo commit, but they obviously aren't: https://github.com/NixOS/nixpkgs/pull/228986
