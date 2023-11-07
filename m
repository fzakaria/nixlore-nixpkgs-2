From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] home-assistant: custom components and lovelace modules
Date: Tue, 07 Nov 2023 10:31:50 +0000
Message-ID: <160346.rc1384708540@nixpkgs.nixlore.dev>
In-Reply-To: <160346.rc1384546002@nixpkgs.nixlore.dev>
References: <160346@nixpkgs.nixlore.dev> <160346.rc1384546002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160346#discussion_r1384708540
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/README.md b/pkgs/servers/home-assistant/custom-components/README.md
> @@ -0,0 +1,37 @@
> [...]
> +## buildCustomComponent
> +
> +Custom components should be packaged using the `buildCustomComponent`
> +function, that is provided by `home-assistant`. It builds upon
> +`buildPythonPackage` but uses a custom install and check phase.
> +
> +Python runtime dependencies that the component requires go into
> +`propagatedBuildInputs`.

hmm, I did try that, but got e.g. `Function called without required argument "aio-geojson-client"`.

I actually want to import libgpiod, but that might be a bit of a special case: there is both a C library with that name in `all-packages.nix` and its python bindings in `python-packages.nix`.
