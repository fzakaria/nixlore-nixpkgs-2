From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fixes for cross-compilation
Date: Mon, 15 Aug 2022 12:54:28 +0000
Message-ID: <186564.rc945694529@nixpkgs.nixlore.dev>
In-Reply-To: <186564.patch.8344f3e888ce@nixpkgs.nixlore.dev>
References: <186564@nixpkgs.nixlore.dev> <186564.patch.8344f3e888ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186564#discussion_r945694529
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/cdemu/client.nix b/pkgs/applications/emulators/cdemu/client.nix
> @@ -5,8 +5,9 @@ let pkg = import ./base.nix {
>    pkgSha256 = "1prrdhv0ia0axc6b73crszqzh802wlkihz6d100yvg7wbgmqabd7";
>  };
>  in callPackage pkg {
> +  nativeBuildInputs = [ makeWrapper ];
>    buildInputs = [ python3Packages.python python3Packages.dbus-python python3Packages.pygobject3

```suggestion
  buildInputs = [
    python3Packages.python python3Packages.dbus-python python3Packages.pygobject3
```
