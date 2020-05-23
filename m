From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unstable nixpkgs.php install error "error: this derivation has bad 'meta.outputsToInstall'"
Date: Sat, 23 May 2020 22:39:54 +0000
Message-ID: <88690.c633149617@nixpkgs.nixlore.dev>
In-Reply-To: <88690@nixpkgs.nixlore.dev>
References: <88690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88690#issuecomment-633149617
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That makes sense (conflicting version). 

```
cb84c4b79d05:/# nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/3paywclzw9rcwy6l3709r1al34qizms4-nix-info
copying path '/nix/store/3paywclzw9rcwy6l3709r1al34qizms4-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.102, Alpine Linux, noversion`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixpkgs-20.09pre224255.e23f5308583"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---

After running `nixos-channel --update`, `nix-env -iA nixpkgs.php` installs successfully. Not sure if this  is an issue in this case then? 

Thanks for the help! Sorry for missing the `nix-info` section.
