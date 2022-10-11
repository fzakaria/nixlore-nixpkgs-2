From: "Itaros" <Itaros@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Racket 8.6 broken on aarch64-darwin
Date: Tue, 11 Oct 2022 07:25:13 +0000
Message-ID: <195086.c1274209128@nixpkgs.nixlore.dev>
In-Reply-To: <195086@nixpkgs.nixlore.dev>
References: <195086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195086#issuecomment-1274209128
X-GitHub-Login: Itaros
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you elaborate more? I have noticed this posted issue and decided to check, considering I need racket in the near future, and I am on M1 Mac mini.

I was unable to replicate by installing with specified command ```nix-env -iA nixpkgs.racket-minimal```
Outcome is valid ```/nix/store/nnsgpvag85c5kjhg6ns4ll3nv0vc6kd6-racket-minimal-8.6```

My system has numerous differences though:

```
nix-shell -p nix-info --run "nix-info -m"
these 2 paths will be fetched (0.01 MiB download, 0.14 MiB unpacked):
  /nix/store/vwrmfx47spb7p3241pvgmbzbacvq2fic-DarwinTools-1
  /nix/store/vzmbw94qf0rhimbr5gfrk0cnd10w59fq-nix-info
copying path '/nix/store/vwrmfx47spb7p3241pvgmbzbacvq2fic-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/vzmbw94qf0rhimbr5gfrk0cnd10w59fq-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.6.0, macOS 12.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"[REDACTED], nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

My nix version is higher. Consider updating your channel and nix version. Maybe it is the culprit?

Additionally, I am on previous macOS release. Is this an upstream regression in racket itself related to os update?

In my case software looks like to be working:
``` 
racket --version
Welcome to Racket v8.6 [cs].
```
