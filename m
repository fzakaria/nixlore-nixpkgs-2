From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mednaffe unable to find mednafen
Date: Wed, 20 Jan 2021 13:25:37 +0000
Message-ID: <110072.c763604082@nixpkgs.nixlore.dev>
In-Reply-To: <110072@nixpkgs.nixlore.dev>
References: <110072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110072#issuecomment-763604082
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried here with nix-build, and indeed it finds a strange mednafen path. It doesn't make a search on the PATH variable, it just hardcodes a wrong path.

The strace says

`access("/nix/store/i0zi69fif77nb8lxzvbvxz25cvwbywfg-mednafen-1.22.2/bin/mednafen", X_OK) = -1 ENOENT (No such file or directory)
`

But the wrapper puts it on

`export PATH='/nix/store/lcvfi9a0pbnfh5cbr9mgjcz2qcm4lmg3-mednafen-1.26.1/bin'${PATH:+':'}$PATH`

This is just ... insane!
