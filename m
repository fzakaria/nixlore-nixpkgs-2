From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] netatalk 3.1.13 -> 3.1.13_3
Date: Thu, 13 Oct 2022 15:59:49 +0000
Message-ID: <193550.c1277840928@nixpkgs.nixlore.dev>
In-Reply-To: <193550@nixpkgs.nixlore.dev>
References: <193550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193550#issuecomment-1277840928
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 193550` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- netatalk

The build failure complain about hash mismatches:
```
error: hash mismatch in fixed-output derivation '/nix/store/2yzygnz2kzsypycqpa4i2r5m1fbbrha5-patch-etc_afpd_directory.c.drv':
         specified: sha256-pXAHRLbzz898zx3bZFDZRaF4+rNR161g1g3frqSM7w8=
            got:    sha256-07YAJs+EtqGcFXbYHDLbILved1Ebtd8ukQepvzy6et0=
error: hash mismatch in fixed-output derivation '/nix/store/mlzm28iax3igb02bfbpgrjssbsmi38gi-patch-etc_afpd_file.c.drv':
         specified: sha256-X8+Fq3NUUci4SJwYH6z+Ft2XxPAYAX8rOCpUHQina8Q=
            got:    sha256-T1WTNa2G6wxKtvMa/MCX3Vx6XZBHtU6w3enkdGuIWus=
error: hash mismatch in fixed-output derivation '/nix/store/mssf53p7fbjgbrip9zfbw44qadk5fqpy-patch-etc_afpd_volume.c.drv':
         specified: sha256-3K25aZoKXNYtmt7czprZ/QotRWIAQw3F3OvOUVNkdxQ=
            got:    sha256-NOZNZGzA0hxrNkoLTvN64h40yApPbMH4qIfBTpQoI0s=
error: hash mismatch in fixed-output derivation '/nix/store/f9nl5rkqyxp07xcrb9f8gxkfm5g8k5k8-patch-etc_cnid__dbd_cmd__dbd__scanvol.c.drv':
         specified: sha256-1M7YeYEZThsV/XZdCEL2DnZSrTEvY/1aC70lsaEDEE0=
            got:    sha256-5QV+tQDo8/XeKwH/e5+Ne+kEOl2uvRDbHMaWysIB6YU=
error: hash mismatch in fixed-output derivation '/nix/store/4qjkwg90x5prifip4yfhh4ax890h5jaa-patch-libatalk_adouble_ad__attr.c.drv':
         specified: sha256-d6tUGq5pQBi6kplElM2Q3ruyF3/dCNsMBdDmYwO0Wbo=
            got:    sha256-Ose6BdilwBOmoYpm8Jat1B3biOXJj4y3U4T49zE0G7Y=
error: hash mismatch in fixed-output derivation '/nix/store/fa63xdnpsc4av7l1ip0zgw6zz7qj73ih-patch-libatalk_adouble_ad__conv.c.drv':
         specified: sha256-4MOpuztC/dKQkFJleABak3Mek+LIhRtL/J20eIcc0Ng=
            got:    sha256-T27WlKVXosv4bX5Gek2bR2cVDYEee5qrH4mnL9ghbP8=
error: hash mismatch in fixed-output derivation '/nix/store/n53jphbxc7nmf4z9jcvlqv58hqw7vfbv-patch-libatalk_adouble_ad__date.c.drv':
         specified: sha256-22uWGfWii9LF4kiDP7u6OJCtT4Cbi5RY3Fo96QtFKDI=
            got:    sha256-fkW5A+7R5fT3bukRfZaOwFo7AsyPaYajc1hIlDMZMnc=
error: hash mismatch in fixed-output derivation '/nix/store/yqfllaab6b28wi6p5q075x1w1g08zcah-patch-libatalk_adouble_ad__flush.c.drv':
         specified: sha256-yI0ESfoweY4xh3J2JGtMGXGLFNK/Acov4s40UFazHVo=
            got:    sha256-k2zTx35tAlsFHym83bZGoWXRomwFV9xT3r2fzr3Zvbk=
error: hash mismatch in fixed-output derivation '/nix/store/wjpsymv2l50r4k41synkdflj7hlwqhx7-patch-libatalk_adouble_ad__open.c.drv':
         specified: sha256-ihuobswSeWFCvflVX0x1OnqWEh/j4eGZKCBdLDnnv2Q=
            got:    sha256-5T7nzuGccMYJzc38GMoy9go4f6XkMS5chcsXu7x9hGM=
error: hash mismatch in fixed-output derivation '/nix/store/8k6a0zd1xx9m75xq9280z5xn9sazrrhl-patch-libatalk_vfs_extattr.c.drv':
         specified: sha256-dMSkTDu0I0eD9BjexgjMCzguu4tFV7uHokf9iCo2N1U=
            got:    sha256-lFWF0Qo8PJv7QKvnMn0Fc9Ruzb+FTEWgOMpxc789jWs=
```
I usually change hashes locally to force a refetch and get the correct value of the hash.
