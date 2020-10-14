From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python{2,3}Package.apprise: fix missing dependencies
Date: Wed, 14 Oct 2020 00:26:37 +0000
Message-ID: <100446.rc504331762@nixpkgs.nixlore.dev>
In-Reply-To: <100446.rc504317432@nixpkgs.nixlore.dev>
References: <100446@nixpkgs.nixlore.dev> <100446.rc504317432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100446#discussion_r504331762
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gntp/default.nix b/pkgs/development/python-modules/gntp/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +  pname = "gntp";
> +  version = "1.0.3";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1q6scs8lp84v0aph6b5c9jhv51rhq2vmzpdd38db92ybkq0g597l";
> +  };
> +

there are tests: https://github.com/kfdm/gntp/tree/master/test

However, it looks like like you would need a growler instance running. I would just say something like:
```
  # requires a growler service to be running
  doCheck = false;
```

to denote why tests were excluded
