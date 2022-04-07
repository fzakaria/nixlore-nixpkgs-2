From: "Garmelon" <Garmelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild fails on Raspberry Pi 3 B
Date: Thu, 07 Apr 2022 14:46:32 +0000
Message-ID: <167181.c1091832436@nixpkgs.nixlore.dev>
In-Reply-To: <167181@nixpkgs.nixlore.dev>
References: <167181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167181#issuecomment-1091832436
X-GitHub-Login: Garmelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest SD image (nixos-sd-image-21.11.336829.e2279b00afd-aarch64-linux.img) just failed for me with a slightly different error after I ran `nixos-generate-config` and `nixos-rebuild boot` without `--upgrade` (transcribed by hand):
```
/build/.attr-0: line 18:    27 Segmentation fault      (core dumped) XDG_DATA_DIRS=$out/share PKGSYSTEM_ENABLE_FSYNC=0 /nix/store/jyrw2x5pa431mlyw1vyjb0v1qn809lbv-shared-mime-info-2.1/bin/update-mime-database -V $out/share/mime > /dev/null
builder for '/nix/store/xmrc8vj84kmf4plgmgzb9b9jvvvd5nks-system-path.drv' failed with exit code 139
[...]
```
I've seen this error before in the logs after I enabled `system.autoUpgrade`.

When I re-ran `nixos-rebuild boot` to capture the output, it went back to crashing on `xsltproc`. The same happens with a `nixos-rebuild boot --upgrade`.

Not sure how to approach debugging an issue like this. I don't even know exactly what is segfaulting here, although I'm assuming it's the command printed by nix(?) after the segfault error. Maybe bisecting the SD images to see when this started could help?
