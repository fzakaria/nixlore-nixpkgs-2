From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glib: Add support for GNOME Console
Date: Mon, 28 Mar 2022 10:26:46 +0000
Message-ID: <165975.c1080474582@nixpkgs.nixlore.dev>
In-Reply-To: <165975@nixpkgs.nixlore.dev>
References: <165975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165975#issuecomment-1080474582
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The window closing immediately might have something to do with the `PATH`, it does the same when running `env PATH=(nix-build -A xfce.xfce4-terminal)/bin result/bin/xfce4-terminal -x ~/.local/bin/test.sh --randomarg` but not when passing it non-existent program, or running it without `PATH` modification `result/bin/xfce4-terminal -x ~/.local/bin/test.sh --randomarg`.

**Edit:** Turns out I need `(nix-build -A bash)/bin:(nix-build -A coreutils)/bin` (Bash for shebang, coreutils for sleep).
