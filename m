From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feeds: init at 0.16.1
Date: Sun, 05 Jul 2020 16:24:57 +0000
Message-ID: <92339.rc449894744@nixpkgs.nixlore.dev>
In-Reply-To: <92339.rc449887699@nixpkgs.nixlore.dev>
References: <92339@nixpkgs.nixlore.dev> <92339.rc449887699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92339#discussion_r449894744
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/feeds/default.nix b/pkgs/applications/networking/feedreaders/feeds/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +    };
> +
> +    propagatedBuildInputs = with python3.pkgs; [
> +      requests
> +      six
> +    ];
> +
> +    doCheck = false;

Default `checkPhase` doesn't seem to do anything (`Ran 0 tests..`). I'm not familiar with Python ecosystem at all, perhaps I'm just missing a `checkInputs` dependency but I simply don't know how to properly invoke the check phase so that tests are ran (the tests folder and its contents are present in the PyPI archive).
