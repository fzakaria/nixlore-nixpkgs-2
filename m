From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _7zz: correct license
Date: Wed, 16 Mar 2022 10:23:41 +0000
Message-ID: <163999.c1068963544@nixpkgs.nixlore.dev>
In-Reply-To: <163999@nixpkgs.nixlore.dev>
References: <163999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163999#issuecomment-1068963544
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

exactly, you can either add an overlay to get it with unRAR globally:

```
final: prev: {
  _7zz = prev._7zz.override { enableUnfree = true; };
}
```

or just override it where you add it to your machine:

```
environment.systemPackages = with pkgs; [
  (_7zz.override { enableUnfree = true; })
];
```

---

we could add `_7zz-unfree`/`_7zz-with-unrar` to all-packages kindof like `polybar` vs `polybarFull` if we see a lot of users that need the unRAR features but aren't comfortable overriding?
