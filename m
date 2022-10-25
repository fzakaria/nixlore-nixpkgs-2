From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] awscli2: 2.7.33 -> 2.8.5
Date: Tue, 25 Oct 2022 19:30:51 +0000
Message-ID: <197270.rc1004887702@nixpkgs.nixlore.dev>
In-Reply-To: <197270.rc1004150584@nixpkgs.nixlore.dev>
References: <197270@nixpkgs.nixlore.dev> <197270.rc1004150584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197270#discussion_r1004887702
X-GitHub-Login: anthonyroussel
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

> Adding a comment explaining the specifics of these failures would be appreciated. I think after that I can hit merge.

It's strange, looks like rebasing my branch against an up-to-date master branch was a resolution to these faulty tests on my laptop.

So I just removed these disabled test paths.
And the build is now ok :)

But unfortunately, I don't know why these tests were failing :/
