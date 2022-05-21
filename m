From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keter: init at 2.0.1
Date: Sat, 21 May 2022 23:26:10 +0000
Message-ID: <162484.rc878771312@nixpkgs.nixlore.dev>
In-Reply-To: <162484.patch.a4d72ad6289a@nixpkgs.nixlore.dev>
References: <162484@nixpkgs.nixlore.dev> <162484.patch.a4d72ad6289a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162484#discussion_r878771312
X-GitHub-Login: ckiee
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

Is there really a reason you have to wrap this? What breaks?

(Also, this could be a one-liner: `executable = "${pkgs.writeShellScript "run" "${pkgs.python3}/bin/blahblahyoucanfillintherest"}"`
