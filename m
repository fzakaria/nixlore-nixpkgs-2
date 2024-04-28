From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchYarnDeps doesn't support v2 (YAML) lockfiles
Date: Sun, 28 Apr 2024 08:00:05 +0000
Message-ID: <254369.c2081380516@nixpkgs.nixlore.dev>
In-Reply-To: <254369@nixpkgs.nixlore.dev>
References: <254369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254369#issuecomment-2081380516
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still an issue.

Turns out you can make the deps reproducible between (non-windows) platforms by predefining the list of supported architecture like so:
```
supportedArchitectures = builtins.toJSON {
  os = [ "darwin" "linux" ];
  cpu = [ "arm" "arm64" "ia32" "x64" ];
  libc = [ "glibc" "musl" ];
};

configurePhase = ''
  # ...
  yarn config set supportedArchitectures --json "$supportedArchitectures"
'';
```

This makes it download all platform/architecture specific dependencies. I updated the example in my previous comment.
