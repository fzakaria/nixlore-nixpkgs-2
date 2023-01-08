From: "strangeglyph" <strangeglyph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add 'cookbook', a simple recipe hoster
Date: Sun, 08 Jan 2023 21:43:57 +0000
Message-ID: <209725.rc1064206759@nixpkgs.nixlore.dev>
In-Reply-To: <209725.rc1064184705@nixpkgs.nixlore.dev>
References: <209725@nixpkgs.nixlore.dev> <209725.rc1064184705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209725#discussion_r1064206759
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/cookbook/default.nix b/pkgs/servers/cookbook/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-ylpQweY1uhzk8vINGGNrQpS/jkVnAWeY9YZfD/i3zdE=";
> +  };
> +
> +  propagatedBuildInputs = with pythonPackages; [ flask ruamel-yaml ];
> +
> +  pythonImportsCheck = [ "flask" "ruamel.yaml" ];
> +  doCheck = false;

I am not sure what the check phase does exactly, but it seems to try to execute the application directly, which then fails without proper setup (some required env variables and a config file). There aren't any proper tests in the project anyway, I'm ashamed to admit
