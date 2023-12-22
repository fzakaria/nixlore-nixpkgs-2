From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: photoprism: thinks assests location is read-only filesystem
Date: Fri, 22 Dec 2023 19:10:58 +0000
Message-ID: <218061.c1868001086@nixpkgs.nixlore.dev>
In-Reply-To: <218061@nixpkgs.nixlore.dev>
References: <218061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218061#issuecomment-1868001086
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> sorry for responding so late. I am currently short on time. the upload of photos into the GUI was never tested by myself, because I am using syncthing for getting images into photoprism.
> 
> I guess the problem comes with:
> 
> ```
> DynamicUser = true;
> ```
> 
> I guess you can create an overlay to set it to `false` and see if it works.

Thanks for the hint, works for me now:

```nix
  systemd.services.photoprism.serviceConfig.DynamicUser = lib.mkForce false;
  users.users.photoprism = {
    group = "photoprism";
    isSystemUser = true;
  };
  users.groups.photoprism = { };
```
