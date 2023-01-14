From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] home-assistant: Add matter support
Date: Sat, 14 Jan 2023 08:10:48 +0000
Message-ID: <210297.c1382688640@nixpkgs.nixlore.dev>
In-Reply-To: <210297@nixpkgs.nixlore.dev>
References: <210297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210297#issuecomment-1382688640
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, I assume that's because for the `checkPhase` I get a `PYTHONPATH` cobbled together, while for `python3.withPackages` I get an actual shared site-packages directory, where everything is linked together.
> 
> With `PYTHONPATH` the lookup seems saturated as soon as it finds its first `chip` package.

You are in the right direction.

With old-fashioned namespace packages we could not "merge" an environment using `PYTHONPATH`; it would stop at the first package and you would not have the chance to load the other ones. With PEP 420 namespace packages this is not the case, and you can have them on `PYTHONPATH`.

Checking the wheels, `home-assistant-chip-clusters` does not have a `__init__.py` and is thus a PEP 420 namespace package. `home-assistant-chip-core` on the other hand does have a (empty) `__init__.py` and registers as a regular package. At that point, it won't be able to load `home-assistant-chip-clusters` anymore. Thus, we have a packaging mistake here. The `__init__.py` from `home-assistant-chip-chip` needs to be removed so it registers as a PEP 420 namespace package as well.
