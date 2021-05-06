From: "kristoff3r" <kristoff3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pwntools: add bash completions
Date: Thu, 06 May 2021 16:00:19 +0000
Message-ID: <121907.c833639512@nixpkgs.nixlore.dev>
In-Reply-To: <121907@nixpkgs.nixlore.dev>
References: <121907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121907#issuecomment-833639512
X-GitHub-Login: kristoff3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM, and builds fine.
>
> But I am not too sure how to test this.
> @kristoff3r Could you provide the expression with `mkShell` you used please?
```
{ pkgs ? import <nixpkgs> {}}:

pkgs.mkShell {
  nativeBuildInputs = with pkgs; [
    python3Packages.pwntools
  ];
}
```
Then run it with `nix-shell -I nixpkgs=<path-to-checked-out-pr>` and try e.g. `shellcraft -f <TAB>`. I don't know if there's a way to get the PR via url, that would be handy.
