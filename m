From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: ati drivers are no longer supported by any kernel >=4.1
Date: Mon, 24 May 2021 09:21:25 +0000
Message-ID: <123972.c846909040@nixpkgs.nixlore.dev>
In-Reply-To: <123972@nixpkgs.nixlore.dev>
References: <123972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123972#issuecomment-846909040
X-GitHub-Login: mudrii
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

Workaround didn't work for me :(  and Just syncup from and nofix yet in the channel. will; wait for a wile
