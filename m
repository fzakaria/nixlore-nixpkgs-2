From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] faq: init at unstable-2022-01-09
Date: Wed, 05 Jul 2023 08:28:21 +0000
Message-ID: <170286.rc1252746821@nixpkgs.nixlore.dev>
In-Reply-To: <170286.patch.b6defcaf9591@nixpkgs.nixlore.dev>
References: <170286@nixpkgs.nixlore.dev> <170286.patch.b6defcaf9591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170286#discussion_r1252746821
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/faq/default.nix b/pkgs/development/tools/faq/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +, fetchFromGitHub
> +, jq
> +, oniguruma
> +}:
> +
> +buildGoModule rec {
> +  pname = "faq";
> +  version = "0.0.7";

> Unfortunately 0.0.7 does not build out of the box - vendor issues. There is no release after that, but only few commits on top.

Then if so, use:

```suggestion
  version = "unstable-2022-01-09";
```

Where the date is the date of the commit you are fetching. Don't forget to change the commit message, and update the PR title.
