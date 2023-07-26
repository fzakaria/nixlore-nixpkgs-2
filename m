From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing `libnvJitLink.so.12` for `libcusparse`
Date: Wed, 26 Jul 2023 14:27:22 +0000
Message-ID: <245519.c1651918775@nixpkgs.nixlore.dev>
In-Reply-To: <245519@nixpkgs.nixlore.dev>
References: <245519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245519#issuecomment-1651918775
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> builder for '/nix/store/...-libcusparse-12.0.1.140.drv

Seems like you need to add libnvjitlink to libcusparse's inputs, conditioned on cudaVersion. Have a look at cudatoolkit/redist/overrides.nix, in particular at the example handling libnvrtc-builtins.so
