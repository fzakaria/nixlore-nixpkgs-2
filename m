From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracker: Unconditionally add checkInputs to nativeBuildInputs
Date: Sun, 09 Jan 2022 03:40:54 +0000
Message-ID: <154096.c1008222934@nixpkgs.nixlore.dev>
In-Reply-To: <154096@nixpkgs.nixlore.dev>
References: <154096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154096#issuecomment-1008222934
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe something is disabling `doCheck`? `checkInputs` should be normally passed to `nativeBuildInputs`.
> 
> https://github.com/NixOS/nixpkgs/blob/cf26d7da025a6df4ea053a9f17e4e1d50cf5fa92/pkgs/stdenv/generic/make-derivation.nix#L150

Oh my, you are right - I do have a local change that disables `doCheck` for this package that I have forgotten about :see_no_evil: But regardless, the package should still build with tests disabled (e.g., cross compilation).

Let me remove tappy from checkInputs.
