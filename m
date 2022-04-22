From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nickel: init at 0.1.0
Date: Fri, 22 Apr 2022 19:36:17 +0000
Message-ID: <169656.rc856518025@nixpkgs.nixlore.dev>
In-Reply-To: <169656.patch.57f964efe9f6@nixpkgs.nixlore.dev>
References: <169656@nixpkgs.nixlore.dev> <169656.patch.57f964efe9f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169656#discussion_r856518025
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/nickel/default.nix b/pkgs/development/interpreters/nickel/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "nickel";
> +  version = "0.1.0";
> +
> +  src  = fetchFromGitHub {
> +    owner = "tweag";
> +    repo = pname;
> +    rev = "59bbb9036c0bacb03f0047f7d843b09cc0361b85"; # why is version failing?

The repository both has a branch and a tag name `0.1.0`. GitHub gets confused and returns an error.

This should work though:
```suggestion
    rev = "refs/tags/${version}";
```
