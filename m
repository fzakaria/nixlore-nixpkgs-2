From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: sqlx-cli
Date: Wed, 29 Sep 2021 13:31:41 +0000
Message-ID: <139767.c930178930@nixpkgs.nixlore.dev>
In-Reply-To: <139767@nixpkgs.nixlore.dev>
References: <139767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139767#issuecomment-930178930
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can do that via an overlay:
```nix
sqlx-cli.overrideAttrs (old: { cargoBuildFlags = (old.cargoBuildFlags or []) ++ ["--feature=test"]; })
```
Unfortunately, you will have to recompile sqlx-cli after that.
