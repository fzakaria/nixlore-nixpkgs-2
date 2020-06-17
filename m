From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qemu documentation is installed into `share/doc/index.html`, creating conflicts
Date: Wed, 17 Jun 2020 21:42:10 +0000
Message-ID: <90486.c645640490@nixpkgs.nixlore.dev>
In-Reply-To: <90486@nixpkgs.nixlore.dev>
References: <90486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90486#issuecomment-645640490
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like an issue with our multiple-outputs hook. It is passing `--docdir=/nix/store/vzs935i92wfpspkfv04brs6hik4bbm6g-qemu-5.0.0/share/doc/`:

https://github.com/NixOS/nixpkgs/blob/11c004fd6b2e3583284c2882c189cbdd13f35e5e/pkgs/build-support/setup-hooks/multiple-outputs.sh#L73

It is similar to the https://github.com/NixOS/nixpkgs/issues/82304.
