From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.config.allowUnfreePredicate does not work with flakes
Date: Wed, 31 Mar 2021 11:04:53 +0000
Message-ID: <118115.c810978290@nixpkgs.nixlore.dev>
In-Reply-To: <118115@nixpkgs.nixlore.dev>
References: <118115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118115#issuecomment-810978290
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might also be that the `hello-unfree` package doesn't come from the same `nixpkgs` instance that NixOS uses, in which case the error will be produced. While not an error, it might make closures larger if different Nixpkgs revisions are used. In this case, the culprit `nixpkgs` instance needs to be imported and configured manually. If you're doing it inside `configuration.nix`, I suggest the following snippet:

(assuming you're using `_module.args` to inject different flakes, if not, modify this example):

```nix
{ config, pkgs, lib, olderNixpkgs }: let
  olderPkgs = import olderNixpkgs config.nixpkgs;
in {
  environment.systemPackages = with olderPkgs; [ hello-unfree ];
}
```

This will make two Nixpkgs configs identical.
