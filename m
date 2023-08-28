From: "yannick-mayeur" <yannick-mayeur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bazarr doesn't start: no module named 'pkgs_resources'
Date: Mon, 28 Aug 2023 16:19:37 +0000
Message-ID: <251588.c1695976095@nixpkgs.nixlore.dev>
In-Reply-To: <251588@nixpkgs.nixlore.dev>
References: <251588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251588#issuecomment-1695976095
X-GitHub-Login: yannick-mayeur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While you wait that the PR is merged you can add this overlay to fix the issue:
```
  nixpkgs.overlays = [
    (final: prev: {
      bazarr = prev.bazarr.overrideAttrs (old: {
        buildInputs = [
          (prev.python3.withPackages (ps: [ ps.lxml ps.numpy ps.gevent ps.gevent-websocket ps.pillow ps.setuptools ]))
        ] ++ [ prev.ffmpeg prev.unar ];
      });
    })
  ];
```

I wanted to come up with a way to merge in the old buildInputs and only add setuptools but I wasn't able to come up with a way. If someone has an better solution I am eager to learn how to do it.
