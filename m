From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] home-assistant: Add matter support
Date: Thu, 12 Jan 2023 12:47:55 +0000
Message-ID: <210297.c1380288373@nixpkgs.nixlore.dev>
In-Reply-To: <210297@nixpkgs.nixlore.dev>
References: <210297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210297#issuecomment-1380288373
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I assume that's because for the `checkPhase` I get a `PYTHONPATH` cobbled together, while for `python3.withPackages` I get an actual shared site-packages directory, where everything is linked together.

With `PYTHONPATH` the lookup seems saturated as soon as it finds its first `chip` package.
