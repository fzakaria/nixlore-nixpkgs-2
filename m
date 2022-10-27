From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yarn2nix: Handle lockfile entries with multiple integrity hashes
Date: Thu, 27 Oct 2022 07:10:01 +0000
Message-ID: <197185.rc1006481206@nixpkgs.nixlore.dev>
In-Reply-To: <197185.patch.1948179a74e8@nixpkgs.nixlore.dev>
References: <197185@nixpkgs.nixlore.dev> <197185.patch.1948179a74e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197185#discussion_r1006481206
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/generateNix.js b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/generateNix.js
> @@ -34,18 +34,24 @@ const { execFileSync } = require('child_process')
> [...]
>    return `    {
>      name = "${fileName}";
>      path =
> -      let${builtinFetchGit ? `
> +      let${
> +        builtinFetchGit
> +          ? `
>          repo = builtins.fetchGit ({

Maybe we should extract this into a variable rather than nest the format-strings so that the indentation does not jump weirdly like this.
