From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.iterfzf: init at 0.5.0.20.0
Date: Sat, 16 Jan 2021 09:24:41 +0000
Message-ID: <94661.rc558830985@nixpkgs.nixlore.dev>
In-Reply-To: <94661.patch.39fa7a0a75e0@nixpkgs.nixlore.dev>
References: <94661@nixpkgs.nixlore.dev> <94661.patch.39fa7a0a75e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94661#discussion_r558830985
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/iterfzf/default.nix b/pkgs/development/python-modules/iterfzf/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  version = "0.5.0.20.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "dahlia";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "0nrfq1zj4pwlgyd8ra5wl7skdbzvnxdh7wwhyh83y7yax8sp1xvj";
> +  };

I'd recommend using the `fetchPypi` function instead (this way you'll benefit from automatic updates):
```nix
  src = fetchPypi {
    inherit pname version;
    sha256 = "0by5pk7w1j2xzhj4l0nw09sz9025pdskbf1b7k87kfkwgbc08vrb";
  };
```
