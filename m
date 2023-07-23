From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.xontrib-*: init at various
Date: Sun, 23 Jul 2023 22:38:21 +0000
Message-ID: <241386.rc1271570208@nixpkgs.nixlore.dev>
In-Reply-To: <241386@nixpkgs.nixlore.dev>
References: <241386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241386#discussion_r1271570208
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/xonsh/xontribs/xontrib-whole-word-jumping/default.nix b/pkgs/shells/xonsh/xontribs/xontrib-whole-word-jumping/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  };
> +
> +  prePatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace '"xonsh>=0.12.5", ' ""
> +  '';
> +
> +  preCheck = "export HOME=/tmp";

```suggestion
  preCheck = ''
    export HOME=$TMPDIR
  '';
```
or use mktemp -d
