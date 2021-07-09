From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Fri, 09 Jul 2021 20:50:02 +0000
Message-ID: <129506.c877448755@nixpkgs.nixlore.dev>
In-Reply-To: <129506@nixpkgs.nixlore.dev>
References: <129506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129506#issuecomment-877448755
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if that justifies pulling the new fontconfig update in, but fwiw the update to 2.13.93 broke quite a few things as far as I can see in the issues.
Also, imagemagick is a bit broken due to fontconfig currently.
```nix
import ./make-test-python.nix ({ lib, ... }: {
  name = "convert-test";
  nodes.machine = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [ imagemagick ];
    virtualisation.memorySize = 1024;
  };

  testScript = ''
    machine.succeed(
        "convert -size 400x40 xc:white -font 'DejaVu-Sans' -pointsize 20 -fill black "
        "-annotate +5+20 'hello world 16-10-2005' /tmp/doc.png"
    )
  '';
})
```

This test succeeds with fontconfig 2.13.92 and 2.13.94, but fails with 2.13.93.
```
convert: unable to read font `DejaVu-Sans'
```
