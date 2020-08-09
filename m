From: "lucperkins" <lucperkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doppler: init at 3.9.1
Date: Sun, 09 Aug 2020 19:42:04 +0000
Message-ID: <94828.rc467621096@nixpkgs.nixlore.dev>
In-Reply-To: <94828.rc467619677@nixpkgs.nixlore.dev>
References: <94828@nixpkgs.nixlore.dev> <94828.rc467619677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94828#discussion_r467621096
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/doppler/default.nix b/pkgs/tools/security/doppler/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    inherit sha256;
> +
> +    owner = "dopplerhq";
> +    repo = "cli";
> +    rev = version;
> +  };

This is perhaps mostly a matter of personal preference, but I've come to see `rec`, following Domen Kozar, as an [anti-pattern](https://nix.dev/anti-patterns/language.html#rec-expression). The way I've done it here has the benefit of making it immediately clear which values need to be updated to update the package and cleanly separates declared and computed values. I won't *insist* on this approach but I would like to see the Nix community move away from `rec`.
