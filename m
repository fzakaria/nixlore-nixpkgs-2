From: "jnetod" <jnetod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: ati drivers are no longer supported by any kernel >=4.1
Date: Sat, 29 May 2021 15:53:01 +0000
Message-ID: <123972.c850855066@nixpkgs.nixlore.dev>
In-Reply-To: <123972@nixpkgs.nixlore.dev>
References: <123972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123972#issuecomment-850855066
X-GitHub-Login: jnetod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW this is the workaround I had in my configuration before #123904 , updating the channel should already fix the issue though:
> 
> ```nix
> nixpkgs.overlays = [
>   (_: prev: {
> 
>     prev.linuxPackagesFor = kernel:
>       (prev.linuxPackagesFor kernel).extend (_: _: { ati_drivers_x11 = null; });
> 
>   })
> ];
> ```

It worked for me. Just had to change `prev.linuxPackagesFor = kernel:` for `linuxPackagesFor = kernel:`.

```nix
nixpkgs.overlays = [
  (_: prev: {
    linuxPackagesFor = kernel:
      (prev.linuxPackagesFor kernel).extend (_: _: { ati_drivers_x11 = null; });
  })
];
```
