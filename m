From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cre2: 0.3.0 -> 0.3.6
Date: Fri, 20 Nov 2020 14:45:59 +0000
Message-ID: <104127.c731211848@nixpkgs.nixlore.dev>
In-Reply-To: <104127@nixpkgs.nixlore.dev>
References: <104127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104127#issuecomment-731211848
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assumed so too, but doing so didn't help - `nix-prefetch-url` also returns the same hash

```
[raghav@t580:~]$ nix-prefetch-url https://github.com/marcomaggi/cre2/archive/v0.3.6.tar.gz --unpack
unpacking...
[0.0 MiB DL]
path is '/nix/store/g8xr4zdzq8n1i4ndp59yi2rdsc0k50p0-v0.3.6.tar.gz'
1h9jwn6z8kjf4agla85b5xf7gfkdwncp0mfd8zwk98jkm8y2qx9q
```

Using a fake hash also results in the same:

```
[raghav@ch-misc:~/nixpkgs/nixpkgs]$ nix-build -A cre2
these derivations will be built:
  /nix/store/98yrcpigphm5lb949037yykl2s3q08hi-source.drv
  /nix/store/gz8s44j6xc34bjp2wxhlpskz5c0p659f-cre2-0.3.6.drv
building '/nix/store/98yrcpigphm5lb949037yykl2s3q08hi-source.drv'...

trying https://github.com/marcomaggi/cre2/archive/v0.3.6.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   123  100   123    0     0    523      0 --:--:-- --:--:-- --:--:--   523
100 51119    0 51119    0     0  97741      0 --:--:-- --:--:-- --:--:-- 97741
unpacking source archive /build/v0.3.6.tar.gz
hash mismatch in fixed-output derivation '/nix/store/azixcya4gnmmc8fgp15ggfj7dqwi836c-source':
  wanted: sha256:0000000000000000000000000000000000000000000000000000
  got:    sha256:1h9jwn6z8kjf4agla85b5xf7gfkdwncp0mfd8zwk98jkm8y2qx9q
cannot build derivation '/nix/store/gz8s44j6xc34bjp2wxhlpskz5c0p659f-cre2-0.3.6.drv': 1 dependencies couldn't be built
error: build of '/nix/store/gz8s44j6xc34bjp2wxhlpskz5c0p659f-cre2-0.3.6.drv' failed
```
