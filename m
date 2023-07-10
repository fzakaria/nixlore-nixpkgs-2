From: "mgurlitz" <mgurlitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Avidemux startup error, missing library (libADM_coreVideoCodec6.so)
Date: Mon, 10 Jul 2023 19:50:57 +0000
Message-ID: <239424.c1629630745@nixpkgs.nixlore.dev>
In-Reply-To: <239424@nixpkgs.nixlore.dev>
References: <239424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239424#issuecomment-1629630745
X-GitHub-Login: mgurlitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried messing with `patchelf` and `makeWrapper` to fix the issue but wasn't able to. When I run `strace` on the broken `avidemux`, it looks for these .so files in many directories, but I was only able to control this search using `LD_LIBRARY_PATH`.

If you want to embed that workaround in an overlay for now, I ended up using this:

```
final: prev:
{
  avidemux = prev.avidemux.overrideAttrs (oldAttrs: {
    buildCommand = oldAttrs.buildCommand + ''
      mv $out/bin/avidemux $out/bin/avidemux3
      echo 'LD_LIBRARY_PATH=$(dirname $(readlink -f $(which avidemux3)))/../lib/ avidemux3 "$@"' >> $out/bin/avidemux
      chmod +x $out/bin/avidemux

      mv $out/bin/avidemux3_cli $out/bin/avidemux3_cli_old
      echo 'LD_LIBRARY_PATH=$(dirname $(readlink -f $(which avidemux3_cli)))/../lib/ avidemux3_cli_old "$@"' >> $out/bin/avidemux3_cli
      chmod +x $out/bin/avidemux3_cli
      '';
  });
}```
