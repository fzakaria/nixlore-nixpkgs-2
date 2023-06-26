From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipmicfg: update to 1.34.1
Date: Mon, 26 Jun 2023 16:28:19 +0000
Message-ID: <220971.r1498944973@nixpkgs.nixlore.dev>
In-Reply-To: <220971@nixpkgs.nixlore.dev>
References: <220971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220971#pullrequestreview-1498944973
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems like a easy merge but the build fails for me locally, can you look into this?
```
nix-build -A ipmicfg       
these 2 derivations will be built:
  /nix/store/pnp4cchhljjvp8c4xm96r1pvrmglvs54-source.drv
  /nix/store/xr7jx7f220zgndrn5433zvcdsj21zh3b-ipmicfg-1.34.1.drv
building '/nix/store/pnp4cchhljjvp8c4xm96r1pvrmglvs54-source.drv'...

trying https://www.supermicro.com/wftp/utility/IPMICFG/IPMICFG_1.34.1_build.221026.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   201  100   201    0     0    387      0 --:--:-- --:--:-- --:--:--   387
100   150  100   150    0     0    198      0 --:--:-- --:--:-- --:--:--   198
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  158k    0  158k    0     0   158k      0 --:--:-- --:--:-- --:--:--  158k
unpacking source archive /build/IPMICFG_1.34.1_build.221026.zip
[/build/IPMICFG_1.34.1_build.221026.zip]
  End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /build/IPMICFG_1.34.1_build.221026.zip or
        /build/IPMICFG_1.34.1_build.221026.zip.zip, and cannot find /build/IPMICFG_1.34.1_build.221026.zip.ZIP, period.
do not know how to unpack source archive /build/IPMICFG_1.34.1_build.221026.zip
error: builder for '/nix/store/pnp4cchhljjvp8c4xm96r1pvrmglvs54-source.drv' failed with exit code 1;
```
