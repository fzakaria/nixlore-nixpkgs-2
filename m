From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix `nixos-rebuild` when cross building flakes
Date: Mon, 01 Jan 2024 18:37:42 +0000
Message-ID: <166502.r1799848749@nixpkgs.nixlore.dev>
In-Reply-To: <166502@nixpkgs.nixlore.dev>
References: <166502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166502#pullrequestreview-1799848749
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think this could work. But I'd prefer to change the commit message to better describe what (and why) is being done here. The title could be:

    Don't reexec `nixos-rebuild --flake` when host and target systems differ

And the commit message could copy some text from the issue, so that people running `git blame` can see easily why this is here. The commit message body could be something like:

```
nixos-rebuild does not work when when building a flake and the host
and target systems are not the same. For example, running the
following on a Darwin system:

    darwin# nixos-rebuild switch --flake ... --build-host linuxhost --target-host linuxhost --config ...

fails with the following error:

    error: a 'x86_64-linux' with features {} is required to build
    '/nix/store/yq1xkqyhb6qh9z4j1bw7b9kdfb0qai2z-nixos-rebuild.drv',
    but I am a 'aarch64-darwin' with features {benchmark,
    big-parallel, nixos-test}

The reason is that nixos-rebuild tries to reexec itself with the newer
version being built. In the example above, it would require
cross-compiling bash and many other tools for Darwin, which would be
problematic for many reasons. Therefore, we simply do not reexec
nixos-rebuild in this case.

Fixes #166499
```
