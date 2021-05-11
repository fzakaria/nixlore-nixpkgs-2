From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] auditwheel: init at 4.0.0
Date: Tue, 11 May 2021 17:46:33 +0000
Message-ID: <122607.c838898277@nixpkgs.nixlore.dev>
In-Reply-To: <122607@nixpkgs.nixlore.dev>
References: <122607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122607#issuecomment-838898277
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for noticing the patchelf reference.
I'm currently experimenting with building manylinux wheels via nix that can be installed on non-nix systems.
I'm not quite sure yet what would be the best approach to achieve this, but auditwheel is definitely useful to analyze the .whl files [produced by buildPythonPackage](https://github.com/NixOS/nixpkgs/pull/122573).

One approach could be to build everything statically. But currently a lot of python builds fail with this.
Or one could build against old library versions and then use patchelf to link against FHS paths.

The problem is, sometimes binaries link against non manylinux libs. I see that auditwheel has a repair functionality where it relocates shared object files into the wheel. I'm not quite sure yet how this can work.
How can you know the absolute path of the shared object before the wheel is installed? What if you install inside a venv?
