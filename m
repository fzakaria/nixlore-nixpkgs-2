From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to avoid python packages conflicts when changing stdenv?
Date: Tue, 17 May 2022 22:34:46 +0000
Message-ID: <117065.c1129387739@nixpkgs.nixlore.dev>
In-Reply-To: <117065@nixpkgs.nixlore.dev>
References: <117065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117065#issuecomment-1129387739
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh Thanks a lot for this! I will test it.

With regards to the approach in https://github.com/NixOS/nixpkgs/issues/117065#issuecomment-805257626, I noticed that some parts of the Python infrastructure use `python.pythonForBuild` (for example, the interpreter used by the "catch conflicts" hook at https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/hooks/default.nix#L96). I think the duplicated packages in the present issue stem from this: `buildPlatform` and `hostPlatform` are the same, so the conflict checker runs, but `python.stdenv` is NOT `python.pythonForBuild.stdenv` when proceeding as in https://github.com/NixOS/nixpkgs/issues/117065#issuecomment-805257626, and somehow both Pythons end up in PATH.

I was unable to bypass this. I guess overriding the `pythonForBuild` stdenv properly would mean rebuilding my whole system, not just the relevant Python parts, but perhaps there is a clean workaround for cases such as overriding stdenv. Do you have any pointers on how to navigate this? Or do you think the best option is just to disable the conflicts check?
