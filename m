From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tensorflow: 2.10.0 -> 2.10.1, tensorflow-bin: 2.9.1 -> 2.9.3
Date: Sat, 26 Nov 2022 11:03:14 +0000
Message-ID: <201997.c1328025445@nixpkgs.nixlore.dev>
In-Reply-To: <201997@nixpkgs.nixlore.dev>
References: <201997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201997#issuecomment-1328025445
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle 
https://github.com/NixOS/nixpkgs/blob/4318e51734c215d6e6b9a53d5cb86d58678744ba/pkgs/development/python-modules/tensorflow/default.nix#L115-L122

The applied patch here may be incomplete. Maybe we need to set the `LIBTOOL` env variable there.

Or we just add the `LIBTOOL` env inside the preBuild hook here:
https://github.com/NixOS/nixpkgs/blob/4318e51734c215d6e6b9a53d5cb86d58678744ba/pkgs/development/python-modules/tensorflow/default.nix#L175-L178

E.g. `export LIBTOOL="${cctools}/bin/libtool"`
