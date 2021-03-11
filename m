From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Thu, 11 Mar 2021 16:33:17 +0000
Message-ID: <112477.c796868619@nixpkgs.nixlore.dev>
In-Reply-To: <112477@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#issuecomment-796868619
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that it works now :tada: 

So I've done quite a bit of experimenting recently, and I have now a sketch of a [complete package and NixOS module for Mobilizon](https://github.com/minijackson/nixpkgs/commit/9f34df8ff5997adc6301f897b070ab2ea357a64f) which works :tada:

This uses RFC42-style settings and generates the `runtime.exs` that I [talked about earlier](https://github.com/NixOS/nixpkgs/pull/112477#issuecomment-778201293).

Some things I had to do to get things working which I think we could integrate in this PR:

- Creating the file `config/runtime.exs` before building the project, else the application will not even look for it at runtime[[1]](https://github.com/minijackson/nixpkgs/blob/9f34df8ff5997adc6301f897b070ab2ea357a64f/pkgs/servers/mobilizon/default.nix#L34)
- Removing the COOKIE file so that it doesn't appear in the nix store, and doesn't produce build randomness[[2]](https://github.com/minijackson/nixpkgs/blob/9f34df8ff5997adc6301f897b070ab2ea357a64f/nixos/modules/services/web-apps/mobilizon.nix#L31)
- Removing the `$out/bin/mobilizon.bat` file, so that it doesn't pollute the PATH when installing the project[[3]](https://github.com/minijackson/nixpkgs/blob/9f34df8ff5997adc6301f897b070ab2ea357a64f/nixos/modules/services/web-apps/mobilizon.nix#L33)

I'm not sure whether it should be in this PR or not, but I think in nixpkgs for project that are going to be used as modules, we will always want `defaultEnvVars = false;` because in order to install the generated `runtime.exs` we will need to copy the wrapper, which will then point to the wrong location.

A bit off-topic, but I'm tempted to open a PR just for the [format](https://github.com/minijackson/nixpkgs/blob/9f34df8ff5997adc6301f897b070ab2ea357a64f/pkgs/pkgs-lib/formats.nix#L110-L222) generating the `runtime.exs`, what do you think?
