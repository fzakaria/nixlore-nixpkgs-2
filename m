From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jsonpath-ng: init at 1.5.2
Date: Wed, 24 Feb 2021 00:55:38 +0000
Message-ID: <114188.rc581506746@nixpkgs.nixlore.dev>
In-Reply-To: <114188.patch.aa55da381026@nixpkgs.nixlore.dev>
References: <114188@nixpkgs.nixlore.dev> <114188.patch.aa55da381026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114188#discussion_r581506746
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jsonpath-ng/default.nix b/pkgs/development/python-modules/jsonpath-ng/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  propagatedBuildInputs = [
> +    decorator
> +    ply
> +    six
> +  ];
> +
> +  # Tests depends on modules out of the OpenStack eco-system and
> +  # those modules were completely removed in 2017

While `oslotest` is specified in `requirements-dev.txt` I don't see it used anywhere in the project.

Looks like a simple pytest case: https://github.com/h2non/jsonpath-ng/blob/652f665e20ffc403c6f6f93a745e599aa44e3909/Makefile#L27
