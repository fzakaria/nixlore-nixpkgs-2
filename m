From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: make kernel packages overridable
Date: Wed, 24 May 2023 03:46:33 +0000
Message-ID: <230498.c1560418099@nixpkgs.nixlore.dev>
In-Reply-To: <230498@nixpkgs.nixlore.dev>
References: <230498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230498#issuecomment-1560418099
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Basically, I want to override the params in generic.nix but repl says otherwise. Prolly, I'm missing the point.
> 
> ```
> nix-repl> linuxPackages.zfsUnstable.override.__functionArgs
> { callPackage = false; kernel = true; linuxKernel = false; stdenv = false; }
> ```

This should work. All args are forwarded to generic.nix as well.

https://github.com/NixOS/nixpkgs/pull/230498/files#diff-9b7bfd29417217b6e3f9ebe9215e7668cbd33b2e54c39afc8d75e579b27a506bR11

I am actually doing this for my systems.
