From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] docker_24: init at 24.0.5
Date: Wed, 15 Nov 2023 21:33:01 +0000
Message-ID: <225309.rc1394830115@nixpkgs.nixlore.dev>
In-Reply-To: <225309.patch.1c353c50ff6f@nixpkgs.nixlore.dev>
References: <225309@nixpkgs.nixlore.dev> <225309.patch.1c353c50ff6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225309#discussion_r1394830115
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -181,14 +182,13 @@ rec {
> [...]
> -      ++ lib.optional withBtrfs btrfs-progs
> -      ++ lib.optional withSystemd systemd
> -      ++ lib.optional withSeccomp libseccomp
> -      ++ plugins;
> -
> -    patches = [
> +
> +    buildInputs = plugins ++ lib.optionals (lib.versionAtLeast version "23") [

This doesn't work on `aarch64-darwin`:

* https://github.com/NixOS/nixpkgs/pull/264461#issuecomment-1813291023
