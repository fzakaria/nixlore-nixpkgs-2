From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium seems blurry since 81 -> 83 update
Date: Sat, 06 Jun 2020 22:53:34 +0000
Message-ID: <89512.c640128554@nixpkgs.nixlore.dev>
In-Reply-To: <89512@nixpkgs.nixlore.dev>
References: <89512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89512#issuecomment-640128554
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, in Chromium 83 I have

```javascript
› window.devicePixelRatio
‹ 1.0026346445083618
```

whereas in Chromium 81 this is simply 1, and, indeed, running Chromium 83 with the command-line option `--force-device-scale-factor=1` changes `window.devicePixelRatio` to 1 and successfully suppresses the blurriness.  I'll add that option to my Chromium wrapper script for now.

Does it count as a NixOS bug that Chromium gets such an irregular `devicePixelRatio`?  In that Chromium ticket, a Chromium developer asks ["Did you ever change your font scale settings?"](https://bugs.chromium.org/p/chromium/issues/detail?id=1087109#c13), but I don't think I did or otherwise have anything suspect in [my font settings](https://github.com/8573/nixos-config/blob/a3ea0f7fa4d64354f2b9615714e547d709e07185/sections/fonts/default.nix).
