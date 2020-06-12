From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yq-go: 3.3.0 -> 3.3.1
Date: Fri, 12 Jun 2020 02:56:55 +0000
Message-ID: <90166.c643036744@nixpkgs.nixlore.dev>
In-Reply-To: <90166@nixpkgs.nixlore.dev>
References: <90166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90166#issuecomment-643036744
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like it added support for completions; Would you mind adding the following?
```nix
  postInstall = ''
    for shell in bash fish zsh; do
      $out/bin/yq shell-completion --variation $shell > yq.$shell
      installShellCompletion yq.$shell
    done
  '';
```
