From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbqn: add replxx option
Date: Thu, 01 Dec 2022 20:50:27 +0000
Message-ID: <203989.rc1037549145@nixpkgs.nixlore.dev>
In-Reply-To: <203989.patch.efbce7d4aa5e@nixpkgs.nixlore.dev>
References: <203989@nixpkgs.nixlore.dev> <203989.patch.efbce7d4aa5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203989#discussion_r1037549145
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bqn/cbqn/default.nix b/pkgs/development/interpreters/bqn/cbqn/default.nix
> @@ -4,6 +4,7 @@
>  , genBytecode ? false
>  , bqn-path ? null
>  , mbqn-source ? null
> +, replxx ? true

I would call it `enableReplxx` to be more inline with the rest of nixpkgs – i.e. so it is not overloaded with how a `replxx` library would be packaged.

Additionally, it should default to `false`, as it breaks the BQN interaction in `bqn-mode`, for example (I believe).
