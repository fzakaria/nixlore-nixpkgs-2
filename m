From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-valgrind: init at 1.3.0
Date: Tue, 05 Jan 2021 23:11:36 +0000
Message-ID: <108388.c754957219@nixpkgs.nixlore.dev>
In-Reply-To: <108388@nixpkgs.nixlore.dev>
References: <108388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108388#issuecomment-754957219
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you basically want to use [makeWrapper](https://nixos.org/manual/nixpkgs/stable/#ssec-stdenv-functions) for that. The bash-code in a post-install hook may look like this then:

``` nix
/* ... */ {
  nativeBuildInputs = [ makeWrapper ];
  postInstall = ''
    wrapProgram $out/bin/cargo-valgrind --prefix PATH : ${stdenv.lib.makeBinPath [ valgrind ]}
  '';
}
```
