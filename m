From: "j-a-m-l" <j-a-m-l@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yarn sets $NODE env variable to the node version from nix which breaks some usages
Date: Mon, 13 Jun 2022 16:48:10 +0000
Message-ID: <145634.c1154152951@nixpkgs.nixlore.dev>
In-Reply-To: <145634@nixpkgs.nixlore.dev>
References: <145634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145634#issuecomment-1154152951
X-GitHub-Login: j-a-m-l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also this problem, @ahmedelgabri, and I've fixed it in a `shell.nix` to have a reproducible local environment for each project:

New project:
```nix
{ pkgs ? import <nixpkgs> {
  overlays = [(
    self: super: {
	  yarn = super.yarn.override {
	    nodejs = pkgs.nodejs-18_x;
	  };
    }
  )];
} }:
  pkgs.mkShell {
    nativeBuildInputs = with pkgs; [
      nodejs-18_x
      yarn
    ];
}
```
Other, older, project, does not need the overlay:
```nix
{ pkgs ? import <nixpkgs> { } }:
  pkgs.mkShell {
    nativeBuildInputs = with pkgs; [
      nodejs-16_x
      yarn
    ];
}
```
