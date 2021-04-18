From: "alsoijw" <alsoijw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-bin wrong ELF class
Date: Sun, 18 Apr 2021 19:41:56 +0000
Message-ID: <118824.c822048796@nixpkgs.nixlore.dev>
In-Reply-To: <118824@nixpkgs.nixlore.dev>
References: <118824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118824#issuecomment-822048796
X-GitHub-Login: alsoijw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found finally part. I need to use `--pure` flag, it create system without inherits installed packages. It also unset system variables, so need `--keep` and list vars like WAYLAND_DISPLAY, XDG_RUNTIME_DIR. And for working hardware video decoding include pkgsi686Linux.libva-utils to nix file.
