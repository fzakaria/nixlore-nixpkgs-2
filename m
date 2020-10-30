From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] robotframework: Add unit tests and optional dependencies
Date: Fri, 30 Oct 2020 04:51:32 +0000
Message-ID: <96873.rc514855973@nixpkgs.nixlore.dev>
In-Reply-To: <96873.rc481315416@nixpkgs.nixlore.dev>
References: <96873@nixpkgs.nixlore.dev> <96873.rc481315416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96873#discussion_r514855973
X-GitHub-Login: jonringer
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

I think the last two could be squashed, one adds tests, then another makes them pass. Ideally, that would just be one commit
