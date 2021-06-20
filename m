From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running a docker image built with nix gives "exec user process caused: no such file or directory"
Date: Sun, 20 Jun 2021 23:50:20 +0000
Message-ID: <99760.c864630494@nixpkgs.nixlore.dev>
In-Reply-To: <99760@nixpkgs.nixlore.dev>
References: <99760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99760#issuecomment-864630494
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce the issue with a recent `nixpkgs` (`51bb9f3e9ab`).

I think the issue stems from the `bash` derivation in `contents` overwriting the `/lib` directory from the Ubuntu base image. That `/lib` directory contains the program interpreter (`/lib/x86_64-linux-gnu/ld-2.31.so`) for the executables coming from Ubuntu, so those executables fail with the mentioned error.

Executables provided by Nix works, eg. you can enter the image with `/bin/bash` if there is bash.

The next thing to do would be figuring out why the `/lib` folder coming from the `contents` is overriding `/lib` from the base image.

This issue feels slightly similar of the one in: https://github.com/NixOS/nixpkgs/issues/102962
