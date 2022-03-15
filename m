From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyinfra: init at 1.7
Date: Tue, 15 Mar 2022 11:38:12 +0000
Message-ID: <164252.c1067888915@nixpkgs.nixlore.dev>
In-Reply-To: <164252@nixpkgs.nixlore.dev>
References: <164252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164252#issuecomment-1067888915
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if `pythonOlder` should be used at all, or if it should even be set to "3.9" since the build fails with python3.8 due to a dependency:

`nix-build . -A python38Packages.pyinfra` fails with `error: pywinrm-0.4.2 not supported for interpreter python3.8`

With the current configuration `nix-build . -A python37Packages.pyinfra` and `nix-build . -A python39Packages.pyinfra` work just fine.
