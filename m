From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smug: add man page
Date: Thu, 10 Mar 2022 21:50:05 +0000
Message-ID: <162801.c1064536858@nixpkgs.nixlore.dev>
In-Reply-To: <162801@nixpkgs.nixlore.dev>
References: <162801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162801#issuecomment-1064536858
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's clearer to fetch upstream tag rather than a commit id to see immediately it is indeed the `version` we claim it is.
You're also missing ldflags to pass to Go build so the tool report its version instead of "dev".
As for installing  the man page, we have a [convenient shell function `installManPage`](https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/stdenv.chapter.md#installshellfiles-installshellfiles) making this easier.

---

You would end up with:

```nix
{ lib, buildGoModule, fetchFromGitHub, installShellFiles }:

buildGoModule rec {
  pname = "smug";
  version = "0.2.7";

  subPackages = [ "." ];

  src = fetchFromGitHub {
    owner = "ivaaaan";
    repo = "smug";
    rev = "v${version}";
    sha256 = "178125835dhnaq9k42yv4pfxpyhgb5179wrxkimb59fy0nk8jzx8";
  };

  vendorSha256 = "1rba5rpvlr8dyhj145b5i57pm4skfpj3vm7vydkn79k6ak6x985x";

  nativeBuildInputs = [ installShellFiles ];

  ldflags = [ "-X=main.version=${version}" ];

  postInstall = ''
    installManPage ./man/man1/smug.1
  '';

  meta = with lib; {
    homepage = "https://github.com/ivaaaan/smug";
    description = "Smug - tmux session manager";
    license = licenses.mit;
    maintainers = with maintainers; [ juboba ];
  };
}
```

Feel free to reuse that and make it your own. :)
