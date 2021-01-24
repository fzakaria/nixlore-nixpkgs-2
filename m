From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-sam-cli: 1.6.2 -> 1.14.0
Date: Sun, 24 Jan 2021 02:43:51 +0000
Message-ID: <104782.rc563227621@nixpkgs.nixlore.dev>
In-Reply-To: <104782.rc563207157@nixpkgs.nixlore.dev>
References: <104782@nixpkgs.nixlore.dev> <104782.rc563207157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104782#discussion_r563227621
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/aws-sam-cli/default.nix b/pkgs/development/tools/aws-sam-cli/default.nix
> @@ -4,54 +4,15 @@
> [...]
> -      });
> -    };
> -  };
> -
> -in
> -
> -with py.pkgs;
> +with python3.pkgs;

I think this is okay, mostly because it's not mixing toolchains. Since it's a "standard" python package, I think the context is apparent enough. However, if it was also doing some c++/rust builds, and something more complicated; then I would agree that scoping is vital.
