From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gdal 3.7.2
Date: Sun, 24 Sep 2023 11:26:49 +0000
Message-ID: <256860.c1732549658@nixpkgs.nixlore.dev>
In-Reply-To: <256860@nixpkgs.nixlore.dev>
References: <256860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256860#issuecomment-1732549658
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, thanks. Can you try to build GDAL with `test_gdallocationinfo_py_3` disabled to check if there are more tests which will fail on your machine ?

```
$ nix-shell -p 'gdal.overrideAttrs (final: prev: { disabledTests = prev.disabledTests ++ [ "test_gdallocationinfo_py_3" ];  })' -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz
```
