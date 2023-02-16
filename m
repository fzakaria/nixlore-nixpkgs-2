From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccal: init at 2.5.3
Date: Thu, 16 Feb 2023 13:20:22 +0000
Message-ID: <216604.c1433079218@nixpkgs.nixlore.dev>
In-Reply-To: <216604@nixpkgs.nixlore.dev>
References: <216604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216604#issuecomment-1433079218
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`zettlr` doesn't seem to actually provide `ps2pdf`, so it still fails. `ghostscript` is probably where you want to get it.

Also, adding `$out` to `PATH` in the wrapper will make the reference to `ccal` itself work, even when `ccalpdf` is called without it having been installed. (Such as when doing `${pkgs.ccal}/bin/ccalpdf` in a nix string generating a shell script somewhere)
