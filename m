From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpris-scrobbler: 0.4.95 -> 0.5.0
Date: Mon, 24 Oct 2022 17:49:28 +0000
Message-ID: <174228.rc1003593670@nixpkgs.nixlore.dev>
In-Reply-To: <174228.patch.5df7d08f7a13@nixpkgs.nixlore.dev>
References: <174228@nixpkgs.nixlore.dev> <174228.patch.5df7d08f7a13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174228#discussion_r1003593670
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/mpris-scrobbler/default.nix b/pkgs/tools/audio/mpris-scrobbler/default.nix
> @@ -15,15 +15,19 @@
> [...]
>      repo   = "mpris-scrobbler";
>      rev    = "v${version}";
> -    sha256 = "sha256-Cqf0egS4XSDiKLdizNHPdS0Zt3jQxw9e78S7n23CuKI=";
> +    sha256 = "sha256-HUEUkVL5d6FD698k8iSCJMNeSo8vGJCsExJW/E0EWpQ=";
>    };
>  
> +  mesonFlags = [
> +    "-Dwerror=false" "-Dversion=${version}"

Weird, it looks to me like `-Werror` has actually been removed: https://github.com/mariusor/mpris-scrobbler/compare/v0.4.95...v0.5.0
What is the error message? Maybe report it upstream?

Also it might be cleaner to have one flag per line to make `git blame` in the future work better.
