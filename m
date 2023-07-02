From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcloud crashes with SIGSEGV on recent nixpkgs unstable
Date: Sun, 02 Jul 2023 09:20:45 +0000
Message-ID: <226339.c1616513305@nixpkgs.nixlore.dev>
In-Reply-To: <226339@nixpkgs.nixlore.dev>
References: <226339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226339#issuecomment-1616513305
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fwiw, @R-VdP, it looks like that hook uses pyelftools to _scan_ the binary files, but all the patching ultimately ends up happening through patchelf - e.g.:

https://github.com/NixOS/nixpkgs/blob/724e8ed8d0a108f72e4c42f3bead7601bbeba64d/pkgs/build-support/setup-hooks/auto-patchelf.py#L252

This also matches my observations in https://github.com/NixOS/patchelf/issues/482#issuecomment-1556159408 where changing the version of patchelf generates files that are broken in different ways, which suggests that something might be going on there :eyes:
