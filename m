From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Integration Test Driver: Improve documentation, Sync Docs with Code docstrings
Date: Sun, 09 Jul 2023 19:30:28 +0000
Message-ID: <242135.rc1257531102@nixpkgs.nixlore.dev>
In-Reply-To: <242135.rc1257467462@nixpkgs.nixlore.dev>
References: <242135@nixpkgs.nixlore.dev> <242135.rc1257467462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242135#discussion_r1257531102
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/machine-docstrings.nix b/nixos/lib/test-driver/machine-docstrings.nix
> @@ -0,0 +1,11 @@
> [...]
> +
> +let
> +  env = { nativeBuildInputs = [ python3 ]; };
> +in
> +
> +runCommand "machine-docstrings.md" env ''
> +  python3 ${./doc.py} ${./test_driver/machine.py} > $out
> +''

I was thinking into a future where we generate more files, in which case the previous code would suggest fine grained derivations. It was not a real problem yet. (The new names are an improvement today.)
