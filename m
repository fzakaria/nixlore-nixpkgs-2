From: "yurkobb" <yurkobb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tor-browser-bundle-bin: fix (noscript) extension startup
Date: Tue, 03 Nov 2020 23:01:39 +0000
Message-ID: <102622.c721419079@nixpkgs.nixlore.dev>
In-Reply-To: <102622@nixpkgs.nixlore.dev>
References: <102622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102622#issuecomment-721419079
X-GitHub-Login: yurkobb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I comment out [this line](https://github.com/NixOS/nixpkgs/blob/7e619b521a22a1c729cca67e234ecaf698043bfa/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix#L290) though, NoScript seems to persist across restarts:

```
rm -f "\$HOME/TorBrowser/Data/Browser/profile.default"/{addonStartup.json.lz4,compatibility.ini,extensions.ini,extensions.json}
```

And HTTPS Everywhere is also listed in `about:addons`.
