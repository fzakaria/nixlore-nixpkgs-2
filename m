From: "dagelf" <dagelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Appimage-run: Browser redirect for login not working
Date: Mon, 22 Jul 2024 05:07:56 +0000
Message-ID: <256864.c2242099033@nixpkgs.nixlore.dev>
In-Reply-To: <256864@nixpkgs.nixlore.dev>
References: <256864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256864#issuecomment-2242099033
X-GitHub-Login: dagelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nvidia Omniverse wants to be able to launch itself from your browser (and startup) - but it doesn't register the url handler properly if running the Appimage, because it can't.

To log in, it takes you to a browser, and then just never logs in. Solution is to copy the url from your browser and run the AppImage with that url as a paramater. (While keeping the original instance you launched, open)

```
$ ./omniverse-launcher-linux.AppImage 'omniverse-launcher://login?state=...
```
(https://forums.developer.nvidia.com/t/omniverse-launcher-appimage-login-not-working-solution/300098)
