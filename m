From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.xxx with Rust requires to recompile rustc
Date: Thu, 28 Sep 2023 04:59:09 +0000
Message-ID: <207435.c1738432733@nixpkgs.nixlore.dev>
In-Reply-To: <207435@nixpkgs.nixlore.dev>
References: <207435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207435#issuecomment-1738432733
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Missing secondary outputs will trigger a recompile and something I've stumbled across many times, especially with nix copy / nix-copy-closure. 

I figured out yesterday that ` nix-store --query --outputs` will list all outputs and then you can check which paths are missing.

This might explain what is happening here.
