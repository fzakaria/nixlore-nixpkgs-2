From: "montchr" <montchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iosevka-bin: 16.7.0 -> 16.8.0
Date: Mon, 19 Dec 2022 00:14:25 +0000
Message-ID: <206413.r1222118565@nixpkgs.nixlore.dev>
In-Reply-To: <206413@nixpkgs.nixlore.dev>
References: <206413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206413#pullrequestreview-1222118565
X-GitHub-Login: montchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Actually, hold up. Looks like the 16.8.0 release was deleted(?) and replaced with 16.8.1 yesterday. Now there is also a 16.8.2…

[Edit with more info]:

- https://github.com/be5invis/Iosevka/releases/tag/v16.8.2
- https://github.com/be5invis/Iosevka/releases/tag/v16.8.1
- Release deleted but tag still exists: https://github.com/be5invis/Iosevka/releases/tag/v16.8.0

With this branch as a flake input in my personal configurations, the build fails:

```console
error: builder for '/nix/store/ay5zi4cphyg61xs03j01c9fxpq6p503q-ttc-iosevka-16.8.0.zip.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://github.com/be5invis/Iosevka/releases/download/v16.8.0/ttc-iosevka-16.8.0.zip
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     9    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download ttc-iosevka-16.8.0.zip from any mirror
       For full logs, run 'nix log /nix/store/ay5zi4cphyg61xs03j01c9fxpq6p503q-ttc-iosevka-16.8.0.zip.drv'.
error: builder for '/nix/store/9hiaghvapab0kj13r69dyazsbpbs8dpg-ttc-iosevka-ss08-16.8.0.zip.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://github.com/be5invis/Iosevka/releases/download/v16.8.0/ttc-iosevka-ss08-16.8.0.zip
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     9    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download ttc-iosevka-ss08-16.8.0.zip from any mirror
       For full logs, run 'nix log /nix/store/9hiaghvapab0kj13r69dyazsbpbs8dpg-ttc-iosevka-ss08-16.8.0.zip.drv'.
error: 1 dependencies of derivation '/nix/store/4bsz7cp25m3lsi8yv7zbwk73rdg4xir6-iosevka-bin-16.8.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zsfyvgrrgdnfmxkdxsvgbsn5365cwbk2-fonts.drv' failed to build
error: 1 dependencies of derivation '/nix/store/d8vfiw3g982xrjwjhya0gllbngaz9l0r-darwin-system-23.05.20221213.1710ed1+darwin4.852f451.drv' failed to build
```
