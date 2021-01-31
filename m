From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: hardware.nvidia.package option for selecting nvidia package
Date: Sun, 31 Jan 2021 04:09:52 +0000
Message-ID: <99323.c770322267@nixpkgs.nixlore.dev>
In-Reply-To: <99323@nixpkgs.nixlore.dev>
References: <99323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99323#issuecomment-770322267
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this should be accompanied with documentation of what the end-user needs to change.

For instance, if the user has something like:

`services.xserver.videoDrivers = [ "nvidiaBeta" ];`

Meaning, the driver is not simply "nvidia", then it needs to be changed to "nvidia" and then the following needs to be added:

`hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.beta;`

Of course the documentation should be written more elegantly, but that's the gist of it.
