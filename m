From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost182: init at 1.82.0
Date: Mon, 24 Apr 2023 03:08:47 +0000
Message-ID: <227057.c1519317394@nixpkgs.nixlore.dev>
In-Reply-To: <227057@nixpkgs.nixlore.dev>
References: <227057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227057#issuecomment-1519317394
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That makes sense, @NickCao, the suggestion to `patchShebangs`—while helpful—changes the `tools/build/src/engine/build.sh` script, but not `bootstrap.sh`, in which the error occurs and which calls the `…engine/build.sh`.

I'm going over the source code while reading through the logs. What I cannot explain is why in [adf](https://logs.ofborg.org/?attempt_id=eaf317e3-ec7a-4bdd-aca7-e3232b986c1b&key=nixos%2Fnixpkgs.227057) the `/nix/store/ssy83226flb80lkhnynkky3sz7hfjfwp-boost-1.79.0.drv` derivation is also built.

Is there a way to run `bootstrap.sh` on ofborg with `-x` ? I see that `boost/generic.nix` sets it as the `configureScript` what possibly implications come with that in terms of the value of `$0`?
