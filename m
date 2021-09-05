From: "livnev" <livnev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kodi.packages: refactor, netflix: init at 1.14.1
Date: Sun, 05 Sep 2021 18:38:53 +0000
Message-ID: <116493.c913204347@nixpkgs.nixlore.dev>
In-Reply-To: <116493@nixpkgs.nixlore.dev>
References: <116493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116493#issuecomment-913204347
X-GitHub-Login: livnev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse Thanks for the quick reply. I had `kodi` installed via `services.xserver.desktopManager.kodi.enable = true;`, so I didn't have `kodi` in `systemPackages`. Adapting your suggestion I tried this, which worked:

```
  nixpkgs.overlays = [
    (self: super: {
      kodi = (super.kodi.withPackages (p: with p; [
        inputstream-adaptive
	netflix
        youtube
      ]));
    })
  ];
```

Not sure which is the recommended way to install `kodi` but maybe worth mentioning this in the release notes idk
