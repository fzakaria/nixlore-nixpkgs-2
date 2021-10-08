From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFP: Video DownloadHelper Companion App (vdhcoapp)
Date: Fri, 08 Oct 2021 20:10:08 +0000
Message-ID: <112046.c939089375@nixpkgs.nixlore.dev>
In-Reply-To: <112046@nixpkgs.nixlore.dev>
References: <112046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112046#issuecomment-939089375
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> > Warning Cannot include file %1 into executable.
>   The file must be distributed with executable as %2.
>   %1: node_modules/opn/xdg-open
>   %2: path-to-executable/xdg-open
> ```

could be the problem

in [npmlock2nix](https://github.com/nix-community/npmlock2nix/blob/master/API.md) you would do something like

```nix
npmlock2nix.build {
  node_modules_attrs = {
    preInstallLinks = {
      "opn"."xdg-open" = "${pkgs.xdg_utils}/bin/xdg-open";
    };
  };
}
```

to create a symlink from `node_modules/opn/xdg-open` to `/nix/store/*-xdg-utils-*/bin/xdg-open`
(i found `pkgs.xdg_utils` with `nix-locate bin/xdg-open`)

if youre stuck, maybe share your draft. this cant be too hard to build from source
