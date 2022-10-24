From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/zsh prefers completions shipped with Zsh over completions shipped with installed packages
Date: Mon, 24 Oct 2022 14:33:39 +0000
Message-ID: <197502.c1289132363@nixpkgs.nixlore.dev>
In-Reply-To: <197502@nixpkgs.nixlore.dev>
References: <197502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197502#issuecomment-1289132363
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eigengrau, curl might be a bad example of this, since just adding `environment.systemPackages = [ curl ]` does not include the completions for curl in your system derivation at all. You have to also include `curl.out` (since the default output is `bin`) in this case. This is a fair bit annoying and non-obvious, but completions do work if you do this.
