From: "perestro1ka" <perestro1ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steampipe doesn't start
Date: Mon, 18 Dec 2023 21:40:27 +0000
Message-ID: <215945.c1861722365@nixpkgs.nixlore.dev>
In-Reply-To: <215945@nixpkgs.nixlore.dev>
References: <215945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215945#issuecomment-1861722365
X-GitHub-Login: perestro1ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone that comes across this at a later date, for me at least ive found the most simple way to do this is with their docker container:
- Obviously have docker installed in nix
- Create a directory in your home or wherever you want to house the configs for steampipe
- Make sure that directory has been chowned to 9193 (steampipe user in the container)
- Create an alias as they explain in their help document about containers; mine looks something like this;
```shell
alias sp = docker run -it --rm --name steampipe --mount $"type=bind,source=($env.HOME)/steampipe/config,target=/home/steampipe/.steampipe/config" --mount type=volume,source=steampipe_plugins,target=/home/steampipe/.steampipe/plugins --mount $"type=bind,source=($env.HOME)/.aws,target=/home/steampipe/.aws" -e AWS_PROFILE=<insert_profile> ghcr.io/turbot/steampipe
```- Continue using steampipe with the "sp" alias

You could easily translate all this to a layered docker image extended with even more options etc within the nix flake itself if you wanted to
