From: "priegger" <priegger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfortivpn: 1.20.3 -> 1.20.5
Date: Wed, 28 Jun 2023 20:48:02 +0000
Message-ID: <240401.c1612085430@nixpkgs.nixlore.dev>
In-Reply-To: <240401@nixpkgs.nixlore.dev>
References: <240401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240401#issuecomment-1612085430
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only tested like this so far (on x86_64 NixOS), but that worked.

```
    pkgs.openfortivpn.overrideAttrs (oldAttrs: rec {
        version = "1.20.5";
        src = pkgs.fetchFromGitHub {
          owner = "adrienverge";
          repo = oldAttrs.pname;
          rev = "v${version}";
          hash = "sha256-jbgxhCQWDw1ZUOAeLhOG+b6JYgvpr5TnNDIO/4k+e7k=";
        };
    })
```
