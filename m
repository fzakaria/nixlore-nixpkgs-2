From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: azuredatastudio crash / dependency
Date: Wed, 12 Feb 2025 22:35:51 +0000
Message-ID: <225989.c2654992104@nixpkgs.nixlore.dev>
In-Reply-To: <225989@nixpkgs.nixlore.dev>
References: <225989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225989#issuecomment-2654992104
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've submitted a PR with a fix. In the meantime, the following overlay should apply the fix:

```nix
final: prev: {
  azuredatastudio = prev.azuredatastudio.overrideAttrs (prevAttrs: {
    nativeBuildInputs = prevAttrs.nativeBuildInputs ++ [final.wrapGAppsHook3];
    preFixup = prevAttrs.fixupPhase;
    # The one thing that fixupPhase-as-a-variable should do is call
    # fixupPhase-as-a-function.
    fixupPhase = "fixupPhase";
  });
}
```

(For anyone who wants to know *how* to do that, it depends on your setup, but at least one of the options at https://nixos.wiki/wiki/Overlays should get you there. I have the overlay in my config at https://github.com/me-and/nixcfg/blob/main/overlays/azuredatastudio.nix)
