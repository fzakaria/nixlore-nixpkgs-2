From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: An infinite recursion in `nix.settings`
Date: Sat, 03 Sep 2022 10:49:59 +0000
Message-ID: <181427.c1236094530@nixpkgs.nixlore.dev>
In-Reply-To: <181427@nixpkgs.nixlore.dev>
References: <181427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181427#issuecomment-1236094530
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@phiadaarr Did you confirm with `--show-trace` that `nix.settings` is involved in your infinite recursion? Does your `nix.settings` reference itself in any way?

If so, you could fix the problem by adding the option declarations you need to [`nix.settings`](https://github.com/NixOS/nixpkgs/blob/0635a54ca38e90e25b26518ff0fb1731a4a52a45/nixos/modules/services/misc/nix-daemon.nix#L464).
