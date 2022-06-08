From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cgit: init
Date: Wed, 08 Jun 2022 11:16:45 +0000
Message-ID: <167319.rc892232899@nixpkgs.nixlore.dev>
In-Reply-To: <167319.patch.45f06d9712bd@nixpkgs.nixlore.dev>
References: <167319@nixpkgs.nixlore.dev> <167319.patch.45f06d9712bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167319#discussion_r892232899
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cgit.nix b/nixos/tests/cgit.nix
> @@ -0,0 +1,58 @@
> [...]
> +        "git init --bare -b master /srv/git/some-repo"
> +        " && git init -b master reference"
> +        " && (cd reference"
> +        " && git remote add origin /srv/git/some-repo"
> +        " && date > date.txt"
> +        " && git add date.txt"
> +        " && git -c user.name=test -c user.email=test@localhost commit -m 'add date'"
> +        " && git push -u origin master)"

maybe something like this would be cooler?
```
"${pkgs.writeScript "test-git" ''
  #!/bin/sh
  set -efu
  git init --bare -b matser /srv/git/some-repo
  git init -b master reference
  ...
''}"
```
