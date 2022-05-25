From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keter: init at 2.0.1
Date: Wed, 25 May 2022 09:22:59 +0000
Message-ID: <162484.rc881428805@nixpkgs.nixlore.dev>
In-Reply-To: <162484.rc878771312@nixpkgs.nixlore.dev>
References: <162484@nixpkgs.nixlore.dev> <162484.rc878771312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162484#discussion_r881428805
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/keter.nix b/nixos/tests/keter.nix
> @@ -0,0 +1,47 @@
> [...]
> +          domain = "localhost";
> +          executable =
> +            let
> +              exe = pkgs.writeShellScript "run" ''
> +                ${pkgs.python3}/bin/python -m http.server $PORT
> +              '';
> +            in
> +            "${exe}";

there was indeed no need to wrap this.
I didn't make it a 1 liner because that would make it go over 80 char limit.
