From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: golangci-lint shells out to go
Date: Thu, 24 Nov 2022 10:28:36 +0000
Message-ID: <202592.c1326255036@nixpkgs.nixlore.dev>
In-Reply-To: <202592@nixpkgs.nixlore.dev>
References: <202592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202592#issuecomment-1326255036
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be rather surprising if it _didn't_ use the `go` in PATH.
```
{ pkgs ? import <nixpkgs> {} }:
with pkgs;
mkShell {
  buildInputs = [
    go_1_21
    golangci-lint 
  ];
}
```
```
{ pkgs ? import <nixpkgs> {} }:
with pkgs;
mkShell {
  buildInputs = [
    go_1_21
    (golangci-lint.override {
      go = pkgs.go_1_21;
    })
  ];
}
```
`nix run nixpkgs#golangci-lint` not working isn't ideal but at least it's a simple error, hardcoding or wrapping `go` makes it complicated.
