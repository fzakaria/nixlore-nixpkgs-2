From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] sourcehut: update all component; lots of fixes
Date: Mon, 21 Aug 2023 11:52:33 +0000
Message-ID: <245394.c1686187013@nixpkgs.nixlore.dev>
In-Reply-To: <245394@nixpkgs.nixlore.dev>
References: <245394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245394#issuecomment-1686187013
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if I am stating the obvious, but it seems that the `builds` failure is due to the fact that a Redis endpoint URL meant for Celery is leaking to the Redis Go client, which should have its own URL, instead.
At the moment, I don't have enough disk space to regenerate a `builds` installation, I'll try to confirm my suspects as soon as I repartition my server and can generate a `config.ini`. `default.nix` and `service.nix` are too freaking confusing for me to inspect manually, I already spent some hours on those and didn't spot anything suspicious; too many recursive merges, options defined here and there, attribute overrides all over the place and closures being passed around.

Also, one day we should refactor this module to respect RFC42, because the amount of options is hideous and the repetition is disturbing.
