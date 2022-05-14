From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Sat, 14 May 2022 10:21:37 +0000
Message-ID: <169296.c1126686455@nixpkgs.nixlore.dev>
In-Reply-To: <169296@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#issuecomment-1126686455
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
  qtWrapperArgs = [ "--set QTWEBENGINEPROCESS_PATH ${qtwebengine.dev}/libexec/" ];
  postInstall = ''
    cp -r ${qtwebengine}/resources/* $out/bin
    cp -r ${qtwebengine}/translations/* $out/bin
  '';
```

This works for me.
