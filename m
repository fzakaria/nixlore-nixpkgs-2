From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixpkgs.lib: add mapDefaultSystem/mapSystem
Date: Sat, 29 May 2021 10:20:43 +0000
Message-ID: <124866.c850809639@nixpkgs.nixlore.dev>
In-Reply-To: <124866@nixpkgs.nixlore.dev>
References: <124866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124866#issuecomment-850809639
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoid boilercode present in most flakes:

```
{
  description = "Flake demo";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs = { self, nixpkgs }:
    nixpkgs.lib.eachDefaultSystem (pkgs:
      {
        packages = {
          hello = pkgs.hello;
        };
        defaultPackage = self.packages.hello;
      }
    );
}
```
