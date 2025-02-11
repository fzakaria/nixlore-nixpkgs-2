From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] readexe: init at 0.1.3
Date: Tue, 11 Feb 2025 16:01:22 +0000
Message-ID: <247799.rc1951128662@nixpkgs.nixlore.dev>
In-Reply-To: <247799.rc1950894285@nixpkgs.nixlore.dev>
References: <247799@nixpkgs.nixlore.dev> <247799.rc1950894285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247799#discussion_r1951128662
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readexe/package.nix b/pkgs/by-name/re/readexe/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    repo = "readexe";
> +    rev = "v${version}";
> +    hash = "sha256-CT1EZQ3t7+5onmcUz5yGxDI24dyelUwYZFcL8YWZgPw=";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook ];
> +
> +  meta = with lib; {

great, thanks for testing it, that was actually the thing i was holding off on before undrafting the PR!

i'm not a fan of removing this `with` but then still using it at the licenses and maintainers part
i'm definitely not up-to-date with the current Nixpkgs style, but i think i prefer either my fairly idiomatic `with lib;`
or not using `with` at all

the rest of your suggestions are excellent, i'm gonna roll them into the single commit, as i don't see a way to take all your suggestions into a single commit, and an additional commit for these style points seems redundant
