From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "duplicity: S3 backups fail with "boto" not being found."
Date: Fri, 24 Jun 2022 11:09:51 +0000
Message-ID: <178658.c1165467749@nixpkgs.nixlore.dev>
In-Reply-To: <178658@nixpkgs.nixlore.dev>
References: <178658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178658#issuecomment-1165467749
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can apply the following [overlay](https://nixos.org/manual/nixpkgs/stable/#chap-overlays) to work around it:

```nix
(final: prev: {
  python3 = prev.python3.override (prevArgs: {
    packageOverrides =
      let
        ourOverrides = finalPp: prevPp: {
          # Remove boto Python package since it breaks duplicity eval.
          # https://github.com/NixOS/nixpkgs/pull/178658
          boto = null;
        };
      in
      lib.composeExtensions
        prevArgs.packageOverrides or (finalPp: prevPp: {})
        ourOverrides;
  });
})
```
