From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clash between awscli2 and aws-sam-cli's botocore
Date: Wed, 01 Sep 2021 14:07:43 +0000
Message-ID: <108516.c910321461@nixpkgs.nixlore.dev>
In-Reply-To: <108516@nixpkgs.nixlore.dev>
References: <108516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108516#issuecomment-910321461
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing a similar issue when combining `aws-adfs` with `awscli2`:

```
± nix-shell -p awscli2 -p python38Packages.aws-adfs
$ aws
...
ImportError: cannot import name 'resolve_imds_endpoint_mode' from 'botocore.utils'
```

Quickfix for me:

```nix
pkgs.writeScriptBin "aws" ''
  #! /usr/bin/env nix-shell
  #! nix-shell --pure -i bash -p awscli2
  exec aws "$@"
''
```
