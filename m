From: "icewind1991" <icewind1991@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: set JDK for newer JetBrains Client versions
Date: Tue, 09 Jan 2024 18:41:36 +0000
Message-ID: <249699.c1883590671@nixpkgs.nixlore.dev>
In-Reply-To: <249699@nixpkgs.nixlore.dev>
References: <249699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249699#issuecomment-1883590671
X-GitHub-Login: icewind1991
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've applied the changes manually with an overlay:

```nix
  jetbrains = prev.jetbrains // {
    gateway = prev.jetbrains.gateway.overrideAttrs (old: {
      installPhase = builtins.replaceStrings ["JETBRAINSCLIENT_JDK"] ["JETBRAINS_CLIENT_JDK"] old.installPhase;
    });
  };
```

and can confirm that this fixes connecting to remote instances.
