From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/pipewire: add transparent ALSA/PulseAudio/JACK support
Date: Fri, 23 Oct 2020 03:39:12 +0000
Message-ID: <93725.rc510575900@nixpkgs.nixlore.dev>
In-Reply-To: <93725.patch.57510bf522c9@nixpkgs.nixlore.dev>
References: <93725@nixpkgs.nixlore.dev> <93725.patch.57510bf522c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93725#discussion_r510575900
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/test-paths.nix b/pkgs/development/libraries/pipewire/test-paths.nix
> @@ -0,0 +1,20 @@
> +{ lib, runCommand, pipewire, paths-out, paths-lib }:
> +
> +runCommand "pipewire-test-paths" { } ''
> +  ${lib.concatMapStringsSep "\n" (p: ''
> +    if [ ! -f "${pipewire.lib}/${p}" ] && [ ! -d "${pipewire.lib}/${p}" ]; then

We should be able to use bash syntax, which is somewhat nicer.

```suggestion
    if [[ ! -f "${pipewire.lib}/${p}" && ! -d "${pipewire.lib}/${p}" ]]; then
```
