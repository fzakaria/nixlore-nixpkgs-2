From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] promexplorer: init at 0.0.3
Date: Wed, 05 Apr 2023 20:45:59 +0000
Message-ID: <224854.rc1159007236@nixpkgs.nixlore.dev>
In-Reply-To: <224854.patch.0a02190f4bc8@nixpkgs.nixlore.dev>
References: <224854@nixpkgs.nixlore.dev> <224854.patch.0a02190f4bc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224854#discussion_r1159007236
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/promexplorer/default.nix b/pkgs/tools/misc/promexplorer/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "marcusramberg";
> +    repo = "promexplorer";
> +    rev = "v${version}";
> +    hash = "sha256-q+m4+aWT3IiI/XGmAm7jrJAxRbzzHr+p58eiHqjEbV0=";
> +  };
> +
> +  buildInputs = with nimPackages; [ illwill illwillwidgets ];

```suggestion
  buildInputs = with nimPackages; [ illwill illwillwidgets ]
    ++ lib.optional stdenv.isDarwin Security;
```
