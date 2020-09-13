From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] barman: init 2.11
Date: Sun, 13 Sep 2020 16:35:41 +0000
Message-ID: <97880.rc487550075@nixpkgs.nixlore.dev>
In-Reply-To: <97880.patch.027184fbd22e@nixpkgs.nixlore.dev>
References: <97880@nixpkgs.nixlore.dev> <97880.patch.027184fbd22e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97880#discussion_r487550075
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/barman/default.nix b/pkgs/tools/misc/barman/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    sha256 = "0w5lh4aavab9ynfy2mq09ga6j4vss4k0vlc3g6f5a9i4175g9pmr";
> +  };
> +
> +  propagatedBuildInputs = [ dateutil argh psycopg2 boto3 argcomplete ];
> +
> +  # Tests are not present in tarball
> +  doCheck = false;
> +

This catches a lot of failures, and checkPhase on buildPythonApplication maps to installCheckPhase on mkDerivation.
```suggestion
  checkPhase = ''
    $out/bin/barman --help > /dev/null
  '';

```
