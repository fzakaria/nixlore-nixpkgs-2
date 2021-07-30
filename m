From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darwin Application Launcher creation expression
Date: Fri, 30 Jul 2021 11:03:40 +0000
Message-ID: <131891.c889817544@nixpkgs.nixlore.dev>
In-Reply-To: <131891@nixpkgs.nixlore.dev>
References: <131891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131891#issuecomment-889817544
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I've started to look at introducing icons into the build.  Apple uses their own icon format, `icns` files.  More than likely icons will need to be converted.  I've encountered a problem of circular dependency:

 - The expression for an application will contain it's icons
 - The expression also has DAL expression as a dependency
 - The DAL expression needs to convert these icons with `makeicns`, but it is built *before* the application.
 

Example, I've added the following in the `element-desktop` nix expression:

```nix
  darwinApplication = makeDarwinApplication {
    name = "Element";
    version = version;
    exec = "$out/bin/${executableName}";
    icon = "$out/share/icons/hicolor/512x512/apps/element.png";
  };
```

And the following in my `darwin-application` expression:

```nix
    makeicns -in ${icon} -out $out/Contents/Resources/${name}.icns
```

Of coursse, the DAL is built before the application, so:

```shell
matthew@matthews-air ~/D/nixpkgs (darwin-app-creation) [1]> nix-build -K -A element-desktop
these derivations will be built:
  /nix/store/7ngpyr3ydsx9zzdpwgyff4rxjrwb14fw-Element.app.drv
  /nix/store/nghv167zaxp7sd509nh6yyjkx63ljigj-element-desktop-1.7.33.drv
building '/nix/store/7ngpyr3ydsx9zzdpwgyff4rxjrwb14fw-Element.app.drv'...
File '/nix/store/1h47g0d8adp6ykdxxnwmx01infiks547-Element.app/share/icons/hicolor/512x512/apps/element.png' does not exist!
note: keeping build directory '/private/tmp/nix-build-Element.app.drv-10'
builder for '/nix/store/7ngpyr3ydsx9zzdpwgyff4rxjrwb14fw-Element.app.drv' failed with exit code 2
cannot build derivation '/nix/store/nghv167zaxp7sd509nh6yyjkx63ljigj-element-desktop-1.7.33.drv': 1 dependencies couldn't be built
```


Any ideas on how to get around this one?
