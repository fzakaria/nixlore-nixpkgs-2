From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ssh-copy-id: init at 8.4p1
Date: Mon, 15 Mar 2021 15:41:54 +0000
Message-ID: <105896.c799522173@nixpkgs.nixlore.dev>
In-Reply-To: <105896@nixpkgs.nixlore.dev>
References: <105896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105896#issuecomment-799522173
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for causing new conflicts to this, but I updated and refactored OpenSSH (due to that one CVE).
Why don't you just
```nix
runCommand "ssh-copy-id-${openssh.version}" ''
  mkdir -p "$out/bin"
  ln -s "${openssh}/bin/ssh-copy-id" "$out/bin"
''
```
instead of writing the whole package?
