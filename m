From: "Ashe" <Ashe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa-git
Date: Fri, 25 Mar 2022 08:07:09 +0000
Message-ID: <165636.c1078759445@nixpkgs.nixlore.dev>
In-Reply-To: <165636@nixpkgs.nixlore.dev>
References: <165636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165636#issuecomment-1078759445
X-GitHub-Login: Ashe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can set the undocumented NixOS options `hardware.opengl.package` and `package32` to the `drivers` output of the mesa derivation which will make applications load custom drivers. The dependency on mesa that applications have is just a loader for these drivers.
> 
> ```nix
>   hardware.opengl = {
>     enable = true;
>     package = pkgs.mesa-custom.drivers;
>     package32 = pkgs.pkgsi686Linux.mesa-custom.drivers;
>   };
> ```

Does this approach involve actually overriding `mesa` in `packageOverrides` / an overlay? Or are you suggesting we build mesa-git separately and simply point `hardware.opengl.package` / `package32` to it?

I made a gist for my work-in-progress configuration, not quite sure which parts need to change in order to try and avoid building the web browser etc: https://gist.github.com/Ashe/c5b479ff9ddb491125cdcb7deb5036cc
