From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] awscli2: 2.7.33 -> 2.8.5
Date: Tue, 25 Oct 2022 13:20:08 +0000
Message-ID: <197270.rc1004479662@nixpkgs.nixlore.dev>
In-Reply-To: <197270.rc1004150584@nixpkgs.nixlore.dev>
References: <197270@nixpkgs.nixlore.dev> <197270.rc1004150584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197270#discussion_r1004479662
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
> @@ -87,13 +92,47 @@ with py.pkgs; buildPythonApplication rec {
> [...]
> +    # Integration tests require networking
> +    "tests/integration"
> +
> +    # Disable slow tests (only run unit tests)
> +    "tests/backends"
> +    "tests/functional"
> +
> +    # Disable failing tests

Adding a comment explaining the specifics of these failures would be appreciated. I think after that I can hit merge.
