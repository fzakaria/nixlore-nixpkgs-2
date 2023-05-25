From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writeScriptBin, writeShellScriptBin: add meta.mainProgram automatically
Date: Thu, 25 May 2023 22:03:37 +0000
Message-ID: <234072.c1563557992@nixpkgs.nixlore.dev>
In-Reply-To: <234072@nixpkgs.nixlore.dev>
References: <234072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234072#issuecomment-1563557992
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But it may guess wrong, especially when the name contains `-[0-9]`.

```
❯ nix run path:.#hello-4y
error: unable to execute '/nix/store/8hwh0frz9yf3gblx3abh1364c8xff5r6-hello-4y/bin/hello': No such file or directory
```

I admit that I forgot about the default-to-`name` behavior, and the above is an edge case. Not sure if such cases are significant enough to be considered by the builder. But it's also trivial to add and doesn't break anything.
