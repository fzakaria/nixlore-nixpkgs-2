From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qimgv: cudaSupport
Date: Mon, 01 Nov 2021 05:19:51 +0000
Message-ID: <144054.c955942004@nixpkgs.nixlore.dev>
In-Reply-To: <144054@nixpkgs.nixlore.dev>
References: <144054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144054#issuecomment-955942004
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am working on a patch to OpenCV to fix this issue correctly.

In the meantime, you can replace `qimgv` with `(qimgv.overrideAttrs (old: { buildInputs = old.buildInputs ++ [ cudatoolkit ]; }))` and it will build and operate properly. On my system I also had to add `wrapGAppsHook` to `buildInputs` to stop it crashing when I tried to open a file dialog but maybe that is just because I run Nix on Ubuntu instead of NixOS.
