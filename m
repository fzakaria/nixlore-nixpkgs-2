From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audiobookshelf: init module
Date: Fri, 29 Sep 2023 19:20:30 +0000
Message-ID: <258012.rc1341722721@nixpkgs.nixlore.dev>
In-Reply-To: <258012.patch.2b4340438182@nixpkgs.nixlore.dev>
References: <258012@nixpkgs.nixlore.dev> <258012.patch.2b4340438182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258012#discussion_r1341722721
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/audiobookshelf.nix b/nixos/tests/audiobookshelf.nix
> @@ -0,0 +1,23 @@
> [...]
> +        port = 1234;
> +      };
> +    };
> +
> +  testScript = ''
> +    machine.wait_for_unit("audiobookshelf.service")
> +    machine.wait_for_open_port(1234)
> +    machine.succeed("curl --fail http://localhost:1234/")

A follow-up might be to extend this test such that it creates & downloads some podcasts.
