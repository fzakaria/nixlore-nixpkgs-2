From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: enable tests
Date: Sat, 02 Oct 2021 22:17:00 +0000
Message-ID: <140317.c932827588@nixpkgs.nixlore.dev>
In-Reply-To: <140317@nixpkgs.nixlore.dev>
References: <140317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140317#issuecomment-932827588
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure about the general consensus but my usual override pattern is
```nix
{
  openssh = super.openssh.overrideAttrs (oA: {
    patches = (oA.patches or []) ++ [ … ];
    prePatch = ''
      ${oA.prePatch or ""}
      …
    '';
  });
}
```

But since I don't know a lot about how other people use overrides, it's probably best to stick with the PR as-is.
