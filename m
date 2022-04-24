From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild test leaves around result link with a flake configuration
Date: Sun, 24 Apr 2022 09:51:44 +0000
Message-ID: <170000.c1107805685@nixpkgs.nixlore.dev>
In-Reply-To: <170000@nixpkgs.nixlore.dev>
References: <170000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170000#issuecomment-1107805685
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like intended behavior based on the source code:

```
# Either upgrade the configuration in the system profile (for "switch"
# or "boot"), or just build it and create a symlink "result" in the
# current directory (for "build" and "test").
```

The reasoning seems to be that since `test` does not touch the profiles unlike the other commands, it must create its own garbage-collector root.
