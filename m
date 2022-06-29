From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastly: init at 3.1.0
Date: Wed, 29 Jun 2022 14:00:58 +0000
Message-ID: <179467.rc909674411@nixpkgs.nixlore.dev>
In-Reply-To: <179467.rc909657589@nixpkgs.nixlore.dev>
References: <179467@nixpkgs.nixlore.dev> <179467.rc909657589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179467#discussion_r909674411
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/fastly/default.nix b/pkgs/misc/fastly/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    ldflags+=" -X 'github.com/fastly/cli/pkg/revision.GoVersion=$(go version)'"
> +  '';
> +
> +  postInstall = ''
> +    HOME=/tmp $out/bin/fastly --completion-script-bash > fastly.bash
> +    HOME=/tmp $out/bin/fastly --completion-script-zsh > fastly.zsh
> +    installShellCompletion fastly.{bash,zsh}
> +  '';

Changed. Yup, completions are working on both platforms with bash and zsh.
