From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.config.allowUnfreePredicate does not work with flakes
Date: Sun, 08 Jan 2023 13:54:00 +0000
Message-ID: <118115.c1374842013@nixpkgs.nixlore.dev>
In-Reply-To: <118115@nixpkgs.nixlore.dev>
References: <118115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118115#issuecomment-1374842013
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You should use `pkgs.system` or `config.nixpkgs.system` instead.

Not `config.nixpkgs.system` because it's also ignored when `pkgs` is set directly. Furthermore it is ill-defined in the context of cross compilation. `pkgs.stdenv.hostPlatform.system` will always give you the `system` for the final host.

`pkgs.system` should be equivalent, but I think someone wanted to deprecate that.

> add a warning

sgtm
