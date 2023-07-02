From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babashka: Add wrapper
Date: Sun, 02 Jul 2023 20:27:58 +0000
Message-ID: <241119.rc1249753668@nixpkgs.nixlore.dev>
In-Reply-To: <241119.patch.4a22edafaabc@nixpkgs.nixlore.dev>
References: <241119@nixpkgs.nixlore.dev> <241119.patch.4a22edafaabc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241119#discussion_r1249753668
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/clojure/babashka.nix b/pkgs/development/interpreters/clojure/babashka.nix
> @@ -1,96 +1,33 @@
> [...]
> 
> -          I’m quite at home in Bash most of the time, but there’s a substantial
> -          grey area of things that are too complicated to be simple in bash, but
> -          too simple to be worth writing a clj/s script for. Babashka really
> -          seems to hit the sweet spot for those cases.
> +  installPhase =
> +    let unwrapped-bin = "${babashka-unwrapped}/bin/bb"; in
> +    ''

Can you add the unwrapped package as passthru? See the mpv package for example.
