From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maestral-gui: fix build by using compatible maestral library
Date: Tue, 02 Aug 2022 02:41:11 +0000
Message-ID: <184177.c1201950077@nixpkgs.nixlore.dev>
In-Reply-To: <184177@nixpkgs.nixlore.dev>
References: <184177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184177#issuecomment-1201950077
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The override isn't "allowed" to be in `all-packages.nix`. So you just do the python3 override inside `maestral-qt/default.nix` instead.

Since we have multiple calls to `makePythonPath` I would do `inherit (python3.pkgs) makePythonPath` at the very top (where you will be override python3 as well).
