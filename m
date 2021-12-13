From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] url-bot-rs: init at 0.3.1; nixos/url-bot-rs: init
Date: Mon, 13 Dec 2021 17:05:46 +0000
Message-ID: <105315.rc767952745@nixpkgs.nixlore.dev>
In-Reply-To: <105315.patch.ce1a4caf07c3@nixpkgs.nixlore.dev>
References: <105315@nixpkgs.nixlore.dev> <105315.patch.ce1a4caf07c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105315#discussion_r767952745
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/url-bot-rs/default.nix b/pkgs/applications/networking/irc/url-bot-rs/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    inherit owner repo;
> +    rev = "v${version}";
> +    sha256 = "0y183z86rkpxxvvzrkkpdxxxpd7lr8nnmwi5nv7k8cfb8fa0xl8n";
> +  };
> +
> +  cargoLock.lockFileContents = builtins.readFile ./Cargo.lock;

This should also work:;
```suggestion
  cargoLock.lockFile = ./Cargo.lock;
```
