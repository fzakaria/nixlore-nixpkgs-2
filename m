From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: restore OpenCL support.
Date: Thu, 02 Sep 2021 16:19:39 +0000
Message-ID: <136402.c911851992@nixpkgs.nixlore.dev>
In-Reply-To: <136402@nixpkgs.nixlore.dev>
References: <136402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136402#issuecomment-911851992
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But mesa_opencl contains all the files from mesa + open cl drivers?

Yes it does. However, duplicated files are not that uncommon on a NixOS system and are introduced with every big mass-rebuild (e.g. on an openssl (patch) update, most packages depending on it do not change, but are still stored multiple times). To only store the files once there is `nix-store --optimise` and the `auto-optimise-store` Nix option which hard-link the files so it is not that much of a problem.

While it might be cleaner to move the OpenCL support it into a separate output, it seems to be not that easily possible. Though if you manage to get it working with an extra output, I’m more than happy to use that instead.

> ```nix
> (super: self: {
>   mesa = super.mesa.override { enableOpenCL = true; }
> })
> ```

Overriding a widely-used package globally will always cause mass-rebuilds. For that reason, `hardware.opengl.packages` and `hardware.opengl.extraPackages` should be used in this case.
