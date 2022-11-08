From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMozillaMach: add curl into crashreporter rpath
Date: Tue, 08 Nov 2022 00:36:45 +0000
Message-ID: <200102.c1306429112@nixpkgs.nixlore.dev>
In-Reply-To: <200102@nixpkgs.nixlore.dev>
References: <200102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200102#issuecomment-1306429112
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested the approach via an overlay that modified the wrapFirefox function and it works \o/
```nix
       (self: super: {
          wrapFirefox = browser: args: (super.wrapFirefox browser args).overrideAttrs ({ buildCommand, ... }: {
            buildCommand = buildCommand + ''
              orig=$(readlink -f $out/lib/firefox/crashreporter)
              rm $out/lib/firefox/crashreporter
              cp $orig $out/lib/firefox/crashreporter
              chmod +rw $out/lib/firefox/crashreporter
              ${super.patchelf}/bin/patchelf --set-rpath "${lib.makeLibraryPath [ super.curl ]}:$(patchelf --print-rpath $out/lib/firefox/crashreporter)" $out/lib/firefox/crashreporter
            '';
          });
        })
```


![image](https://user-images.githubusercontent.com/638836/200445314-bb697a1c-4a8c-4465-921c-763b051b9027.png)
