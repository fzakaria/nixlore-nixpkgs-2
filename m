From: "cw789" <cw789@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Wed, 10 Feb 2021 09:01:12 +0000
Message-ID: <112477.c776551842@nixpkgs.nixlore.dev>
In-Reply-To: <112477@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#issuecomment-776551842
X-GitHub-Login: cw789
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Raphael.
I can have a look, but won't be able to test at the moment, as I'm currently sick.

First thing I notice, **buildMix** seems to be a different thing then.
Former it was to build (compile) Elixir dependencies (packages / libraries).
Now it will create a release (services).

```
mkdir: cannot create directory ‘/nix/store/n8wm8iy4w51na8b4bzizx6yxhwd693fl-union-0.0.1/tmp’: Permission denied
```
To this trouble - releases always need a writable tmp directory,
wich default is release_directory/tmp.
As your release is within the nix store which is never writable,
you need to change the tmp directory before starting the release.
This could be archived by setting env variable `RELEASE_TMP` - to e.g. /home/xxx/my_release_tmp

You can do this also within env.sh (documented within mix release).
