From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coder: fix web frontend building
Date: Sun, 18 Dec 2022 10:42:50 +0000
Message-ID: <197613.rc1051574157@nixpkgs.nixlore.dev>
In-Reply-To: <197613.patch.56ecab709a5a@nixpkgs.nixlore.dev>
References: <197613@nixpkgs.nixlore.dev> <197613.patch.56ecab709a5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197613#discussion_r1051574157
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/coder/default.nix b/pkgs/development/tools/coder/default.nix
> @@ -14,18 +24,58 @@ buildGoModule rec {
> [...]
> +    yarnLock = src + "/site/yarn.lock";
> +    hash = "sha256-xWHLllnJOivjxS56Hp9QhV7oNQhW6TROrzIN1B77eKE=";
> +  };
> +in
> +buildGoModule rec {
> +  inherit pname version src;
> +
> +  subPackages = [ "cmd/coder" ];

do we intentionally not want to build `cliui`?

I would prefer `doCheck = false;` and eliding this line (as the effect is the same, the tests are skipped), but if you prefer can we at least:

```suggestion
  subPackages = [ "cmd/..." ];
```
