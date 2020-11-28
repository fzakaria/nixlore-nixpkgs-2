From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [ruby] bundlerEnv does not respect propagatedBuildInputs
Date: Sat, 28 Nov 2020 17:30:30 +0000
Message-ID: <105079.c735259895@nixpkgs.nixlore.dev>
In-Reply-To: <105079@nixpkgs.nixlore.dev>
References: <105079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105079#issuecomment-735259895
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is the only reason to add `propagatedBuildInputs` to the spec, is not it?

It doesn't add it to the environment.

This is a common issue in python as well, the solutions is patch the correct nix logic into the package. Something similar to:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/ffmpeg-python/default.nix
and
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/ffmpeg-python/ffmpeg-location.patch
