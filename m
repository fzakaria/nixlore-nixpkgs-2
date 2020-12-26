From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stochas: init at 1.3.4
Date: Sat, 26 Dec 2020 14:54:56 +0000
Message-ID: <107577.rc549000934@nixpkgs.nixlore.dev>
In-Reply-To: <107577.rc548890593@nixpkgs.nixlore.dev>
References: <107577@nixpkgs.nixlore.dev> <107577.rc548890593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107577#discussion_r549000934
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/stochas/default.nix b/pkgs/applications/audio/stochas/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  version = "1.3.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "surge-synthesizer";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0b26mbj727dnygavz4kihnhmnnvwsr9l145w6kydq7bd7nwiw7lq";
> +    leaveDotGit = true; # for SURGE_VERSION

Looks like I made a mistake.
When I remove ``leaveDotGit = true;`` and change the hash, I get back the original hash from the build.
When I change it back, there is no build and the original pkg get's installed.
