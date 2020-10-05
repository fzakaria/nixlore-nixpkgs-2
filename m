From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer: use the configured nix package for nixos-install
Date: Mon, 05 Oct 2020 18:06:30 +0000
Message-ID: <99615.rc499779090@nixpkgs.nixlore.dev>
In-Reply-To: <99615.patch.544059b01f30@nixpkgs.nixlore.dev>
References: <99615@nixpkgs.nixlore.dev> <99615.patch.544059b01f30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99615#discussion_r499779090
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
> @@ -23,7 +23,7 @@ let
>      inherit (pkgs) runtimeShell;
>      nix = config.nix.package.out;
>      path = makeBinPath [
> -      pkgs.nixUnstable

the path actually used to just be `path = makeBinPath [ nixos-enter ];`. I see a `nix =` above which should substitute `@nix@` in the file. 
```
export PATH=@nix@/bin:$PATH
```
There also shouldn't be multiple nix versions in `PATH` https://github.com/NixOS/nix/blob/649d3aaf2481b928120b6ce77d68b1b7c68f69e6/src/nix/doctor.cc#L72. So I think we just need to remove this here entirely.
