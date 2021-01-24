From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ajour: init at 0.6.3
Date: Sun, 24 Jan 2021 22:52:29 +0000
Message-ID: <108738.c766453863@nixpkgs.nixlore.dev>
In-Reply-To: <108738@nixpkgs.nixlore.dev>
References: <108738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108738#issuecomment-766453863
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something is really weird.

> anonymous function at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-3/pkgs/tools/games/ajour/default.nix:1:1 called without required argument 'kdialog', at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-3/lib/customisation.nix:69:16

```
❯ nix-build -A kdialog
/nix/store/v1gs4i0akskajmin3kvid5pvxa15zkda-kdialog-20.08.3
```

I renamed this from `kdeApplications.kdialog` as of a few days ago, as I couldn't find that anymore, and still can't.

```
❯ nix-build -A kdeApplication.kdialog
error: --- AttrPathNotFound ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix-build
attribute 'kdeApplication' in selection path 'kdeApplication.kdialog' not found
```

I've just rebased this onto master and it still builds for me with just `kdialog`. I am clueless.
