From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.feedparser: 5.2.1 -> 6.0.1
Date: Wed, 18 Nov 2020 06:28:57 +0000
Message-ID: <101635.rc525842115@nixpkgs.nixlore.dev>
In-Reply-To: <101635.patch.9aea33faeed4@nixpkgs.nixlore.dev>
References: <101635@nixpkgs.nixlore.dev> <101635.patch.9aea33faeed4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101635#discussion_r525842115
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/feedparser/default.nix b/pkgs/development/python-modules/feedparser/default.nix
> @@ -1,19 +1,25 @@
> [...]
> +    sha256 = "0k77c66ia4m64kmdfa2yv8z8887hhwx91pv8b4s2ix23mbf8xa3c";
>    };
>  
> -  # lots of networking failures
> -  doCheck = false;
> +  propagatedBuildInputs = [ sgmllib3k ];
> +
> +  checkPhase = "python tests/runtests.py";

```suggestion
  checkPhase = "${python.interpreter} tests/runtests.py";
```
support alternate interpreters
