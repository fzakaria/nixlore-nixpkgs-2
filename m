From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome-dev: fix error on startup
Date: Fri, 30 Apr 2021 13:51:59 +0000
Message-ID: <121267.r649237610@nixpkgs.nixlore.dev>
In-Reply-To: <121267@nixpkgs.nixlore.dev>
References: <121267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121267#pullrequestreview-649237610
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks! I've tested it via `nix-build nixos/tests/chromium.nix -A chrome-dev` and the other two channels still work as well (I wasn't sure if `crashpad_handler` is already present there).

Full failure before this change:
```
machine # [   11.036407] traps: chrome[946] trap int3 ip:561e64a76627 sp:7ffc007b3d30 error:0 in chrome[561e6491c000+824f000]
machine # [946:946:0430/134349.601380:FATAL:double_fork_and_exec.cc(131)] execv /nix/store/fc3blfi9m8k0z0i1jkzww7njb06xwiml-google-chrome-dev-92.0.4491.6/share/google/chrome-unstable/crashpad_handler: No such file or directory (2)
```

I'll backport it to 20.09 as well.

Reviewed-by: primeos <primeos@users.noreply.github.com>
