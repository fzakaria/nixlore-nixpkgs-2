From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emilua: init at 0.4.3
Date: Sun, 03 Sep 2023 20:04:56 +0000
Message-ID: <253005.rc1314310227@nixpkgs.nixlore.dev>
In-Reply-To: <253005.rc1314239164@nixpkgs.nixlore.dev>
References: <253005@nixpkgs.nixlore.dev> <253005.rc1314239164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253005#discussion_r1314310227
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/emilua/default.nix b/pkgs/development/interpreters/emilua/default.nix
> @@ -0,0 +1,112 @@
> [...]
> +  src = fetchFromGitLab {
> +      owner = "emilua";
> +      repo = "emilua";
> +      rev = "v${version}";
> +      hash = "sha256-vZITPQ1qUHhw24c0HKdR6VenviOc6JizQQ8w7K94irc=";
> +  };
> +
> +  buildInputs = [

This is a bit harder to understand and it's linked to cross compilation.
Summarizing, `nativeBuildInputs` are used when the software is built, while `buildInputs` are used when the software is running.

https://nixos.org/manual/nixpkgs/stable/#ssec-stdenv-dependencies

You can look at the Nixpkgs source code to pick some examples.
