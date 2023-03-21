From: "XaydBayeck" <XaydBayeck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leftwm: fix to also patchelf lefthk-worker
Date: Tue, 21 Mar 2023 00:53:25 +0000
Message-ID: <197018.c1477138749@nixpkgs.nixlore.dev>
In-Reply-To: <197018@nixpkgs.nixlore.dev>
References: <197018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197018#issuecomment-1477138749
X-GitHub-Login: XaydBayeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your share.

I wrote a more briefer version:
```nix
self: super:

{
  leftwm = super.leftwm.overrideAttrs (oldAttrs:
    let
      rpathLibs = oldAttrs.buildInputs;
    in
    {
      postInstall = ''
        for p in $out/bin/left*; do
          patchelf --set-rpath "${super.lib.makeLibraryPath rpathLibs}" $p
        done
      '';
    });
}
```
Hope this can help people.
