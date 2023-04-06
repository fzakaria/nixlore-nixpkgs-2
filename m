From: "Silic0nS0ldier" <Silic0nS0ldier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clash between awscli2 and aws-sam-cli's botocore
Date: Thu, 06 Apr 2023 00:23:23 +0000
Message-ID: <108516.c1498326139@nixpkgs.nixlore.dev>
In-Reply-To: <108516@nixpkgs.nixlore.dev>
References: <108516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108516#issuecomment-1498326139
X-GitHub-Login: Silic0nS0ldier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sounds like an issue I've seen with using `awscli2` and `python39` in the same `mkShell` call (on commit c8bc2f2c0d4abafe71132097976380e59d14c7c8).

e.g.

```nix
# ...
with nixpkgs;
mkShell {
  buildInputs = [
    awscli2
    python39
  ];
}
```

The observed result is that Python 3.10 is resolved in `which python3` because `awscli2` comes first. The workaround used in my case was to force `awscli2` to use the same Python version.

```nix
# ...
with nixpkgs;
mkShell {
  buildInputs = [
    (awscli2.override { python3 = python39; })
    python39
  ];
}
```

Ideally this "`PATH` leakage"  wouldn't be occurring at all. As others have pointed out, `PYTHONPATH` is also involved with the specific issue reported.
