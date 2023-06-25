From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qc: 0.4.0 -> 0.5.0
Date: Sun, 25 Jun 2023 11:13:48 +0000
Message-ID: <238773.c1606041163@nixpkgs.nixlore.dev>
In-Reply-To: <238773@nixpkgs.nixlore.dev>
References: <238773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238773#issuecomment-1606041163
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried several ways (which wasn't easy, because nix didn't let me always write to temp files), but I always got empty shell completion files...
```nix
  postInstall = ''
    compdir=$(mktemp -d)

    for shell in bash zsh fish; do
      # gives me an nix error
#    $out/bin/qc completion $shell > $compdir/$shell

      # this writes the file
      cat <($out/bin/qc completion $shell) > $compdir/$shell
    done

    installShellCompletion --cmd qc \
      --bash $compdir/bash \
      --zsh $compdir/zsh \
      --fish $compdir/fish
  '';
```
