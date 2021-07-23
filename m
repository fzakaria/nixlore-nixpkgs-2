From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.python-lsp-black: init at 1.0.0
Date: Fri, 23 Jul 2021 13:30:06 +0000
Message-ID: <130327.rc675565692@nixpkgs.nixlore.dev>
In-Reply-To: <130327.patch.5bcc3d05ba6c@nixpkgs.nixlore.dev>
References: <130327@nixpkgs.nixlore.dev> <130327.patch.5bcc3d05ba6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130327#discussion_r675565692
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-lsp-black/default.nix b/pkgs/development/python-modules/python-lsp-black/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "python-lsp";
> +    repo = "python-lsp-black";
> +    rev = "v${version}";
> +    sha256 = "1blxhj70jxb9xfbd4dxqikd262n6dn9dw5qhyml5yvdwxbv0bybc";
> +  };
> +
> +  disabled = !isPy3k;

```suggestion
  disabled = pythonOlder "3.6";
```

https://github.com/python-lsp/python-lsp-black/blob/master/setup.cfg#L18
