From: "ilpianista" <ilpianista@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.molecule{,-docker}: init
Date: Wed, 22 Sep 2021 15:06:46 +0000
Message-ID: <138849.rc714041225@nixpkgs.nixlore.dev>
In-Reply-To: <138849.rc713923427@nixpkgs.nixlore.dev>
References: <138849@nixpkgs.nixlore.dev> <138849.rc713923427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138849#discussion_r714041225
X-GitHub-Login: ilpianista
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/molecule-docker/default.nix b/pkgs/development/python-modules/molecule-docker/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    requests
> +  ];
> +
> +  nativeBuildInputs = [
> +    setuptools-scm
> +  ];
> +
> +  checkPhase = "true";

The tests needs `ansible-playbook` to run, but if I add it, then I get:

```
Found duplicated packages in closure for dependency 'ansible':
  ansible 2.9.26 (/nix/store/w2bi455gbz60j04k72qf3d0crjnd8am7-python3.8-ansible-2.9.26/lib/python3.8/site-packages)
  ansible 3.4.0 (/nix/store/izy6iilv0iv679slin9yzipfqrrkfdlr-python3.8-ansible-3.4.0/lib/python3.8/site-packages)

Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.
```
