From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: Simplify screen sharing
Date: Tue, 20 Jul 2021 11:19:29 +0000
Message-ID: <123034.c883312663@nixpkgs.nixlore.dev>
In-Reply-To: <123034@nixpkgs.nixlore.dev>
References: <123034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123034#issuecomment-883312663
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed on Matrix, this is the error that appears for HM
```
  UNIT                           LOAD      ACTIVE SUB    DESCRIPTION                            
● wlsunset.service               not-found failed failed wlsunset.service                       
● xdg-desktop-portal-wlr.service loaded    failed failed Portal service (wlroots implementation)
```

and for `nixos-rebuild`

```
ln: failed to create symbolic link '/nix/store/lj3zw0xfqh4h51vwjrfkv1kvhij3hipk-user-units/xdg-desktop-portal-wlr.service': File exists
```

Both issues are resolved when `xdg.portal.enable = true` is removed.
