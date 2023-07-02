From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimal-bootstrap: use recursive FOD to make nix unpack bootstrap sources
Date: Sun, 02 Jul 2023 13:27:37 +0000
Message-ID: <241001.rc1249526984@nixpkgs.nixlore.dev>
In-Reply-To: <241001.patch.c69282508c87@nixpkgs.nixlore.dev>
References: <241001@nixpkgs.nixlore.dev> <241001.patch.c69282508c87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241001#discussion_r1249526984
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/bootstrap-sources.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/bootstrap-sources.nix
> @@ -71,11 +71,11 @@ rec {
> [...]
> -    name = "${name}.nar.xz";
> +    inherit name;
>      system = builtins.currentSystem;
> -    outputHashMode = "flat";
> +    outputHashMode = "recursive";
>      inherit outputHashAlgo;
> -    outputHash = "sha256-ig988BiRTz92hhZZgKQW1tVPoV4aQ2D69Cq3wHvVgHg=";
> +    outputHash = "sha256-FpMp7z+B3cR3LkQ+PooH/b1/NlxH8NHVJNWifaPWt4U=";

Now that this is the same hash, can we avoid writing it down twice?
