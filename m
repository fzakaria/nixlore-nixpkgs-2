From: "nicobonada" <nicobonada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vivaldi doesn't open links from external applications (when commandLineArgs has newlines)
Date: Sat, 22 Oct 2022 16:14:55 +0000
Message-ID: <197243.c1287837993@nixpkgs.nixlore.dev>
In-Reply-To: <197243@nixpkgs.nixlore.dev>
References: <197243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197243#issuecomment-1287837993
X-GitHub-Login: nicobonada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what I have in my home.nix:
```nix
    (vivaldi.override {
        commandLineArgs = ''
            --use-gl=desktop \
            --ignore-gpu-blocklist \
            --enable-gpu-rasterization \
            --enable-zero-copy \
            --enable-features=VaapiVideoDecoder
        '';
    })
```

I just tested by replacing that whole thing with just `vivaldi` and it also works as expected.
