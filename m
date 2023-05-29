From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beancount-mode: init at 2023-02-04
Date: Mon, 29 May 2023 18:57:13 +0000
Message-ID: <228942.rc1209512625@nixpkgs.nixlore.dev>
In-Reply-To: <228942.r1449793699@nixpkgs.nixlore.dev>
References: <228942@nixpkgs.nixlore.dev> <228942.r1449793699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228942#discussion_r1209512625
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/beancount-mode/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/beancount-mode/default.nix

This PR currently fails to build because `elpaBuild` expects `src` to be a tarball, which `fetchFromGitHub` does not satisfied.

An easier way is to use `melpaBuild`:
```nix
{ lib
, melpaBuild
, fetchFromGitHub
, emacs
, writeText
}:

let
  rev = "519bfd868f206ed2fc538a57cdb631c4fec3c93e";
in
melpaBuild {
  pname = "beancount";
  version = "20230205.436";

  src = fetchFromGitHub {
    owner = "beancount";
    repo = "beancount-mode";
    inherit rev;
    hash = "sha256-nTEXJdPEPZpNm06uYvRxLuiOHmsiIgMLerd//dA0+KQ=";
  };

  commit = rev;

  recipe = writeText "recipe" ''
    (beancount :repo "beancount/beancount-mode" :fetcher github)
  '';

  meta = {
    homepage = "https://github.com/beancount/beancount-mode";
    description = "Emacs major-mode to work with Beancount ledger files";
    maintainers = with lib.maintainers; [ polarmutex ];
    license = lib.licenses.gpl3Only;
    inherit (emacs.meta) platforms;
  };
}

```
