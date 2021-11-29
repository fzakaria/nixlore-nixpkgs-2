From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix Shell returns arm64 processor architecture on M1 Mac
Date: Mon, 29 Nov 2021 18:42:05 +0000
Message-ID: <147914.c981910718@nixpkgs.nixlore.dev>
In-Reply-To: <147914@nixpkgs.nixlore.dev>
References: <147914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147914#issuecomment-981910718
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently current version of `config.guess` from [GNU Config repo](https://git.savannah.gnu.org/gitweb/?p=config.git) because it includes [the following fix](https://git.savannah.gnu.org/gitweb/?p=config.git;a=commit;h=2593751ef).

Thanks to that the architecture reported is `aarch64-apple-darwin20.6.0` instead of `arm64-apple-darwin20.6.0`.

This might be able to fix my issue if such updated `config.guess` is used, but the return value from `uname -p` might still be an issue for other software and build setups.
