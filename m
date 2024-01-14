From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot add account to etesync-dav
Date: Sun, 14 Jan 2024 14:30:01 +0000
Message-ID: <251635.c1890968524@nixpkgs.nixlore.dev>
In-Reply-To: <251635@nixpkgs.nixlore.dev>
References: <251635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251635#issuecomment-1890968524
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Try using `https://api.etebase.com` as the `apiUrl`. It seems the default is `https://api.etesync.com`, which does not work.
> 
> https://github.com/NixOS/nixpkgs/blob/317484b1ead87b9c1b8ac5261a8d2dd748a0492d/nixos/modules/services/misc/etesync-dav.nix#L26

Thanks a lot!

I changed:
```nix
    services.etesync-dav = {
      enable = true;
    };
```
to:
```nix
    services.etesync-dav = {
      enable = true;
      apiUrl = "https://api.etebase.com";
    };
```
in `/etc/nixos/configuration.nix`, ran `sudo nixos-rebuild switch`, and was able to log in on `http://localhost:37358/.web/add/`.

Should `apiUrl = "https://api.etebase.com"` become the package's default?
