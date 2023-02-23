From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rich-cli: fix dependency versions
Date: Thu, 23 Feb 2023 08:53:35 +0000
Message-ID: <217762.c1441394621@nixpkgs.nixlore.dev>
In-Reply-To: <217762@nixpkgs.nixlore.dev>
References: <217762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217762#issuecomment-1441394621
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


You could try to override `textual` to 0.1.18. Something like that should work:

```bash
let
  python = python3.override {
    packageOverrides = self: super: {
      textual = super.textual.overrideAttrs (oldAttrs: rec {
        version = "0.1.18";
        src = oldAttrs.src.override {
          inherit version;
          sha256 = "sha256-XVmbt8r5HL8r64ISdJozmM+9HuyvqbpdejWICzFnfiw=";
        };
      });
    };
  };
in
```
