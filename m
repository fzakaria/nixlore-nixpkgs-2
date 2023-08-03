From: "jsirois" <jsirois@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.pkgs.pex vendoring fails
Date: Thu, 03 Aug 2023 17:33:25 +0000
Message-ID: <246448.c1664369898@nixpkgs.nixlore.dev>
In-Reply-To: <246448@nixpkgs.nixlore.dev>
References: <246448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246448#issuecomment-1664369898
X-GitHub-Login: jsirois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, after following the multi-user install instructions for the `nix` command here: https://nixos.org/download.html and enabling flakes, etc - I do repro:
```
$ cat ~/.config/nix/nix.conf
experimental-features = nix-command flakes
$ nix shell nixpkgs#python3.pkgs.pex
$ which pex
/nix/store/hsjy0mbj4j7kyd0ycsrfadlp6r367inf-python3.10-pex-2.1.137/bin/pex
$ pex
[Errno 13] Permission denied: '/tmp/tmp5kwm0by3/.bootstrap/pex/__init__.py'
```

So, for someone with knowledge of nixos vs nix shell vs flakes, this would presumably mean something.

I'll continue to dig in my shell to see what's up.
