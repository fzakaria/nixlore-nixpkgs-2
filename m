From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pytest-xdist --forked can break on darwin
Date: Tue, 04 Oct 2022 00:05:31 +0000
Message-ID: <194290.c1266224475@nixpkgs.nixlore.dev>
In-Reply-To: <194290@nixpkgs.nixlore.dev>
References: <194290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194290#issuecomment-1266224475
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, splendid. I remember this issue from our python setup at work.

The `--forked` argument is configured through the `pytest-xdist` setup hook, which was introduced in march 2022 (50402f8839f1a12bed6461a1ea3c232b24706c0c).

```bash
pytestXdistHook() {
    pytestFlagsArray+=(
        "--numprocesses=$NIX_BUILD_CORES"
        "--forked"
    )
}

[...]
```

The question is whether we just allow unsafe forking for the pytest-xdist setup hook, or find a way to not pass `--forked` on darwin. I don't think we're willing to give it up altogether. Wondering if matching on `$OSTYPE` would be appropriate.
