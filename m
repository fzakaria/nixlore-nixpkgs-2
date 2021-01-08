From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/redshift: use config file instead of passing parameters, using RFC42
Date: Fri, 08 Jan 2021 03:22:26 +0000
Message-ID: <108739.rc553719695@nixpkgs.nixlore.dev>
In-Reply-To: <108739.patch.8e5f670aa2d7@nixpkgs.nixlore.dev>
References: <108739@nixpkgs.nixlore.dev> <108739.patch.8e5f670aa2d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108739#discussion_r553719695
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
> @@ -88,51 +69,90 @@ in {
>        example = "/bin/redshift-gtk";

Since we are already breaking the backwards compatibility with this module I am thinking of changing this option to:

```nix
{
  type = types.path;
  default = ${pkgs.redshift}/bin/redshift;
}
```

This way, we at least have some type checking in here (and ensure that the user entered an existing path), but on the other hand this may make this module more error prone since the user may forget to set the correct `cfg.package` option (that is still necessary for https://github.com/NixOS/nixpkgs/pull/108739/files#diff-61e7d28082c9dd1fe9bd0282f55b1cd33f1397fa87b424b6fdf71253e591bc02R125).

If someone has a better solution, suggestions are welcome too.
