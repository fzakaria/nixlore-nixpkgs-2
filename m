From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python37.withPackages has broken venv module
Date: Sun, 24 May 2020 06:11:54 +0000
Message-ID: <88711.c633185123@nixpkgs.nixlore.dev>
In-Reply-To: <88711@nixpkgs.nixlore.dev>
References: <88711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88711#issuecomment-633185123
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if it was feasible to patch the pythons `sys` module with, say `nix_base_prefix` and `nix_base_exec_prefix` to be able to detect the *real* base on runtime, and set the `base_prefix` and `base_exec_prefix` to the env var `NIX_PYTHONPREFIX` if python was invoked through the wrapper script. 
That way we could pretend against venv and virtualenv that the wrapped one is the base python and then site-packages should work, i guess, but that needs to be confirmed.
Does that make sense?
