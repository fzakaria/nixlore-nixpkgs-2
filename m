From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mastodon: fix init db on remote postgresql
Date: Mon, 21 Mar 2022 11:27:46 +0000
Message-ID: <117126.rc831003450@nixpkgs.nixlore.dev>
In-Reply-To: <117126.rc830990382@nixpkgs.nixlore.dev>
References: <117126@nixpkgs.nixlore.dev> <117126.rc830990382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117126#discussion_r831003450
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -287,6 +287,7 @@ in
>    man = handleTest ./man.nix {};
>    mariadb-galera = handleTest ./mysql/mariadb-galera.nix {};
>    mastodon = handleTestOn ["x86_64-linux" "i686-linux" "aarch64-linux"] ./web-apps/mastodon.nix {};
> +  mastodon-extdb = handleTestOn ["x86_64-linux" "i686-linux" "aarch64-linux"] ./web-apps/mastodon-extdb.nix {};

> This shouldn't be a separate test, but rather an addition to the one we have. Too much duplicate code otherwise.
> 
> We should abstract over running a test against a mastodon instance, e.g. by introducing a function `make-mastodon-test`, that accepts `nodes`. See `nixos/tests/postgresql.nix` for inspiration, even though there it takes the postgresql version as an argument.

Now I don't know how to implement such a test.



> Also perspectively, but that is outside the scope of this PR, I think it would be cool if we'd test that all components that one can run externally (postgresql, nginx, redis, smtp) are also tested. What do you think about that?

Running nginx from other server doesn't make sense

By default, only running `mastodon` test.
Test `mastodon-extdb` serves as an additional check.
For example - tests of nginx, systemd, mysql, run independently of each other.
