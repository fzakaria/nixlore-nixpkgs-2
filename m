From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tachidesk-server: init at 0.7.0
Date: Sat, 30 Dec 2023 23:21:26 +0000
Message-ID: <257733.c1872624762@nixpkgs.nixlore.dev>
In-Reply-To: <257733@nixpkgs.nixlore.dev>
References: <257733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257733#issuecomment-1872624762
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:thinking: I was able to get it working with `jdk17_headless` 
by adding a `-Dsuwayomi.tachidesk.config.server.initialOpenInBrowserEnabled=false` flag to the wrapper:

```nix
  buildCommand = ''
    makeWrapper ${jdk}/bin/java $out/bin/tachidesk-server --add-flags "-Dsuwayomi.tachidesk.config.server.initialOpenInBrowserEnabled=false -jar $src"
  '';

```

I would suggest the following:

- Default the package to use `jdk17`, as it appears to be intended to be usable with a browser.
- Make sure the `suwayomi.tachidesk.config.server.initialOpenInBrowserEnabled` option is set to `false` in the systemd service.
- Perhaps the module can override the package to use `jdk17_headless`.
