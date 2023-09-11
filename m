From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] github-copilot-cli: init at 0.1.33
Date: Mon, 11 Sep 2023 17:28:10 +0000
Message-ID: <228854.rc1321860770@nixpkgs.nixlore.dev>
In-Reply-To: <228854.rc1320659509@nixpkgs.nixlore.dev>
References: <228854@nixpkgs.nixlore.dev> <228854.rc1320659509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228854#discussion_r1321860770
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/github-copilot-cli/default.nix b/pkgs/tools/misc/github-copilot-cli/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  '';
> +
> +  dontNpmBuild = true;
> +
> +  meta = with lib; {
> +    description = "A CLI experience for letting GitHub Copilot help you on the command line";
> +    homepage = "https://githubnext.com/projects/copilot-cli/";
> +    license = licenses.free;

This was an oversight on my part. Sorry about that. The package on NPM doesn't contain a license, and not knowing much about how licenses work, I didn't know what to select for the license, so I picked `licenses.free`, and hoped that other folks would point out if that was wrong. Might be a good idea for the `nixpkgs` manual to explicitly say in the [`lib.licenses.unfree`](https://nixos.org/manual/nixpkgs/stable/#lib.licenses.unfree-unfree) that if a package does not have a license explicitly specified, the the package should be marked as `unfree`.
