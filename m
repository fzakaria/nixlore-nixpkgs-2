From: "colin-arnott-xero" <colin-arnott-xero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: golangci-lint shells out to go
Date: Thu, 24 Nov 2022 09:27:58 +0000
Message-ID: <202592.c1326178987@nixpkgs.nixlore.dev>
In-Reply-To: <202592@nixpkgs.nixlore.dev>
References: <202592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202592#issuecomment-1326178987
X-GitHub-Login: colin-arnott-xero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am thinking about this from a reproducibility perspective: a derivation must describe all of its dependencies, right? and if needed, one can override the input attrs:
```nix
pkgs.golangci-lint.override {
  go = pkgs.go_1_20;
}
```
