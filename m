From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: memory leak when building: cargo-geiger
Date: Sun, 23 Apr 2023 11:21:27 +0000
Message-ID: <227644.c1519040280@nixpkgs.nixlore.dev>
In-Reply-To: <227644@nixpkgs.nixlore.dev>
References: <227644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227644#issuecomment-1519040280
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for raising. It's probably case 4 & 7:

```
test test_package::case_4 has been running for over 60 seconds
test test_package::case_7 has been running for over 60 seconds
```

https://hydra.nixos.org/build/215622104/nixlog/2

Have you tried building the upstream project, both as is & in a nix sandbox? I'm thinking this isn't a nixpkgs specific issue.
If you could raise an issue on the upstream repo I'll update and disable all tests under `test_package` for now
