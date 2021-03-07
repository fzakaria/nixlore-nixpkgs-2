From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pure-cdb: init at 3.1.1
Date: Sun, 07 Mar 2021 15:58:31 +0000
Message-ID: <115333.rc589050290@nixpkgs.nixlore.dev>
In-Reply-To: <115333.patch.8597fe2032a0@nixpkgs.nixlore.dev>
References: <115333@nixpkgs.nixlore.dev> <115333.patch.8597fe2032a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115333#discussion_r589050290
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pure-cdb/default.nix b/pkgs/development/python-modules/pure-cdb/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  version = "3.1.1";
> +
> +  # Archive on pypi has no tests.
> +  src = builtins.fetchGit {
> +    url = "https://github.com/bbayles/python-pure-cdb";
> +    rev = "a1f496a95b892c1304e637fb352f663c65eb2655";
> +  };
> +

```suggestion
  src = fetchFromGitHub {
    owner = "bbayles";
    repo = "python-pure-cdb";
    rev = "v.${version}";
    sha256 = "1g17i3......wf";
  };
```

see https://nixos.org/manual/nixpkgs/unstable/#fetchfromgithub
