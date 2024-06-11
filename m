From: "HannesGitH" <HannesGitH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to manually replicate/reproduce/obtain the sha256 hash specified in Nix with fetchgit or fetchFromGitHub?
Date: Tue, 11 Jun 2024 00:34:36 +0000
Message-ID: <191128.c2159553013@nixpkgs.nixlore.dev>
In-Reply-To: <191128@nixpkgs.nixlore.dev>
References: <191128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191128#issuecomment-2159553013
X-GitHub-Login: HannesGitH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Here's an example to get that sha256. You can verify this example against [the current pkg for the GitHub CLI](https://github.com/NixOS/nixpkgs/blob/cd749f58ba83f7155b7062dd49d08e5e47e44d50/pkgs/applications/version-management/git-and-tools/gh/default.nix#L11).
> > ```shell
> > nix-shell -p nix-prefetch-git jq --run "nix hash to-sri sha256:\$(nix-prefetch-git --url https://github.com/cli/cli --quiet --rev v2.20.2 | jq -r '.sha256')"
> > ```
> 
> This may now be
> 
> ```shell
> nix-shell -p nix-prefetch-git jq --run "nix hash convert --to sri sha256:\$(nix-prefetch-git --url https://github.com/cli/cli --quiet --rev v2.49.2 | jq -r '.sha256')"          
> sha256-RevdHBF/7etEstUhsTO9KVK45KTiJnhAhAZAamuEUwk=
> ```

now it is only `nix hash to-sri` even
