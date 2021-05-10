From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnuradio 3.9 is missing Qt5 wrapper
Date: Mon, 10 May 2021 21:04:53 +0000
Message-ID: <122486.c837340468@nixpkgs.nixlore.dev>
In-Reply-To: <122486@nixpkgs.nixlore.dev>
References: <122486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122486#issuecomment-837340468
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to change https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/radio/gnuradio/wrapper.nix#L99 with
```diff
     ++ lib.optionals (unwrapped.hasFeature "gr-qtgui" unwrapped.features)
       # 3.7 builds with qt4
-      (if unwrapped.versionAttr.major == "3.8" then
+      (if lib.versionAtLeast unwrapped.versionAttr.major "3.8" then
         [
```

Now everything is working fine !
