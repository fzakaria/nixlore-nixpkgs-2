From: "ThibaultLemaire" <ThibaultLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzdoom: Fix kdialog not found
Date: Sun, 04 Sep 2022 15:42:49 +0000
Message-ID: <187713.c1236367004@nixpkgs.nixlore.dev>
In-Reply-To: <187713@nixpkgs.nixlore.dev>
References: <187713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187713#issuecomment-1236367004
X-GitHub-Login: ThibaultLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works, but falls back to an SDL window.

I failed to apply @Lassulus' suggestion to expose the current system. Adding

```nix
postInstall = ''
      wrapProgram $out/lib/gzdoom/gzdoom --prefix PATH ":" /run/current-system/sw/bin/
    '';
```

still starts an SDL window.
