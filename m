From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatall: init at 1.54.83
Date: Sun, 26 Nov 2023 14:34:17 +0000
Message-ID: <254797.c1826800352@nixpkgs.nixlore.dev>
In-Reply-To: <254797@nixpkgs.nixlore.dev>
References: <254797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254797#issuecomment-1826800352
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like one has to use absolute paths in `prePatch`/`postPatch` since those are passed to the `fetchNpmDeps` function and the `nativeBuildInputs` are not:

https://github.com/NixOS/nixpkgs/blob/a694f3f8d84dbe95560f98956b968c88a97de3a7/pkgs/build-support/node/build-npm-package/default.nix#L47-L51
