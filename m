From: "maxice8" <maxice8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abuild: 3.7.0 -> 3.9.0
Date: Fri, 18 Mar 2022 23:28:23 +0000
Message-ID: <163248.c1072885754@nixpkgs.nixlore.dev>
In-Reply-To: <163248@nixpkgs.nixlore.dev>
References: <163248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163248#issuecomment-1072885754
X-GitHub-Login: maxice8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed a new version that uses the following in `buildInputs`:

```nix
    # for $out/bin/apkbuild-cpan and $out/bin/apkbuild-pypi
    (perl.withPackages (ps: with ps; [
      LWP
      JSON
      ModuleBuildTiny
      LWPProtocolHttps
      IPCSystemSimple
    ]))
```

the perl that is called by the autopatch has the packages available and it should cover them all (I have merely added the ones mentioned in the dependencies of the Alpine Linux APKBUILD subpackage).
