From: "lockejan" <lockejan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-team: init at 1.7.0
Date: Wed, 23 Mar 2022 11:46:27 +0000
Message-ID: <164372.rc833164929@nixpkgs.nixlore.dev>
In-Reply-To: <164372.rc832896086@nixpkgs.nixlore.dev>
References: <164372@nixpkgs.nixlore.dev> <164372.rc832896086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164372#discussion_r833164929
X-GitHub-Login: lockejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-team/default.nix b/pkgs/applications/version-management/git-and-tools/git-team/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  vendorSha256 = "sha256-xJMWPDuqoNtCCUnKuUvwlYztyrej1uZttC0NsDvYnXI=";
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = ''
> +    go run main.go --generate-man-page > $out/${pname}.1
> +    installManPage $out/${pname}.1

While I generally like the idea, this is actually failing on my machine during build.

>@nix { "action": "setPhase", "phase": "installPhase" }
installing
installManPage: error: path missing manpage section suffix: /dev/fd/63
