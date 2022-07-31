From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: didyoumean: 1.1.0 -> 1.1.3
Date: Sun, 31 Jul 2022 07:34:10 +0000
Message-ID: <184088.c1200367716@nixpkgs.nixlore.dev>
In-Reply-To: <184088@nixpkgs.nixlore.dev>
References: <184088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184088#issuecomment-1200367716
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- To update the hashes, simply set `sha256 = "";` and `cargoSha256 = "";`, and update them as suggested by `nix build .#didyoumean`. Having done it right, you'll have
```nix
  src = fetchFromGitHub {
    owner = "hisbaan";
    repo = "didyoumean";
    rev = "v${version}";
    sha256 = "sha256-hHl9PGNDFN7Dad2JOlAy99dz0pC9OmphwYMJHBBwx7Y=";
  };

  cargoSha256 = "sha256-rjkj9MO6fXVOk3fA87olGt/iIaJ8Zv/cy/Cqy/pg6yI=";
```
- To install the man page and the shell completions, set
```nix
  nativeBuildInputs = [
    installShellFiles
  ];

  postInstall = ''
    installManPage man/dym.1
    installShellCompletion completions/dym.{bash,fish}
    installShellCompletion --zsh completions/_dym
  '';
```
- You may also need to set `doCheck = false;` on some platforms (at least on `aarch64-darwin`?). Before doing this, feel free to make a pull request.
