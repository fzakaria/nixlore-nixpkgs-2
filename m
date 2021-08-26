From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rustup requires wrong libc version
Date: Thu, 26 Aug 2021 13:44:12 +0000
Message-ID: <135714.c906427040@nixpkgs.nixlore.dev>
In-Reply-To: <135714@nixpkgs.nixlore.dev>
References: <135714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135714#issuecomment-906427040
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks. I thought the days of these kinds of issues where gone since I switched to NixOS.

They would be if you used the rust and cargo packages directly. But as far as I understand rustup is a highly imperative tool that doesn't really belong into the nix ecosystem but is just the simplest way to setup rust. We could probably patch it to detect changed dependencies and then rebuild but this would still break with garbage collection etc. So simply either use a shell.nix/flake.nix with rust and cargo directly or you probably have to live with the drawbacks of rustup.
