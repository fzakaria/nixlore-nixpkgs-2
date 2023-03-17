From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlcmd: init at 0.15.3
Date: Fri, 17 Mar 2023 20:55:50 +0000
Message-ID: <221699.c1474395004@nixpkgs.nixlore.dev>
In-Reply-To: <221699@nixpkgs.nixlore.dev>
References: <221699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221699#issuecomment-1474395004
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @superherointj I didn't find the completion option. How did you find this out?

./results/sqlcmd/bin/sqlcmd completion bash
./results/sqlcmd/bin/sqlcmd completion fish
./results/sqlcmd/bin/sqlcmd completion zsh

Copy:
```
  postInstall = ''
    installShellCompletion --cmd sqlcmd \
      --bash <($out/bin/sqlcmd completion bash) \
      --fish <($out/bin/sqlcmd completion fish) \
      --zsh <($out/bin/sqlcmd completion zsh)
  '';
```
