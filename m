From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivial-builders: refactor writeTextFile to be overridable, fixes #126344
Date: Thu, 17 Jun 2021 14:17:05 +0000
Message-ID: <126758.rc653609287@nixpkgs.nixlore.dev>
In-Reply-To: <126758.patch.3a98af7eab55@nixpkgs.nixlore.dev>
References: <126758@nixpkgs.nixlore.dev> <126758.patch.3a98af7eab55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126758#discussion_r653609287
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/test-overriding.nix b/pkgs/build-support/trivial-builders/test-overriding.nix
> @@ -0,0 +1,75 @@
> [...]
> +      export BASHOPTS
> +      shopt -s extglob
> +      ${old.checkPhase}
> +      # Technically, if you want to restore the previous state, you want to save
> +      # the previous state and restore it, instead of set/unset + export/unexport;
> +      # this is just meant as a simple example.
> +      shopt -u extglob
> +      export -n BASHOPTS

```suggestion
      (
          export BASHOPTS
          shopt -s extglob
          ${old.checkPhase}
      )
```
