From: "WhittlesJr" <WhittlesJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] robotframework: Add unit tests and optional dependencies
Date: Thu, 10 Sep 2020 16:32:30 +0000
Message-ID: <96873.rc486479721@nixpkgs.nixlore.dev>
In-Reply-To: <96873.rc481315416@nixpkgs.nixlore.dev>
References: <96873@nixpkgs.nixlore.dev> <96873.rc481315416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96873#discussion_r486479721
X-GitHub-Login: WhittlesJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/robotframework/default.nix b/pkgs/development/python-modules/robotframework/default.nix
> @@ -1,15 +1,23 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0drsw2jm6qlx9j15lj71l5bwgmsqa36pcqq61rk02xy6zvsp68dd";
>    };
>  
> +  propagatedBuildInputs = [ tkinter ];
> +
> +  checkPhase = ''

@jonringer, looks like I only needed to skip one test file, so I'm just adding a patch that deletes it. (I don't see a convenient way to skip certain tests with this custom runner they have.) 

I'm also running their "acceptance" tests. The unit tests run in only a few seconds, but the acceptance tests take minutes to complete. Should we include the acceptance tests in checkPhase?

I am actually finding more missing libraries by running their acceptance tests, so it has been beneficial. Is it important to try to avoid making the build process take a long time?
