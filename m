From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/nano:_add_enable,_package_option,_do_not_?= =?utf-8?q?create_/etc/nanorc_by_=E2=80=A6?=
Date: Sun, 23 Jul 2023 18:27:54 +0000
Message-ID: <244324.rc1271540418@nixpkgs.nixlore.dev>
In-Reply-To: <244324.rc1271340143@nixpkgs.nixlore.dev>
References: <244324@nixpkgs.nixlore.dev> <244324.rc1271340143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244324#discussion_r1271540418
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nano.nix b/nixos/modules/programs/nano.nix
> @@ -32,20 +33,15 @@ in
> [...]
> -          ""
> -      ])
> -      ++ ( lib.optionals (cfg.nanorc != "") [
> -        "# The lines below have been set from value of programs.nano.nanorc"
> -        cfg.nanorc
> -      ])
> -    );
> +    programs.nano.nanorc = lib.mkIf cfg.syntaxHighlight ''

> nano is a defaultPackage, so this could break some people's setups

~~The file is only recently created since the refactor of the module. Before it wasn't there, otherwise I wouldn't have noticed it on the update.~~

Before it only was

```
[root@host:~]# cat /etc/nanorc

include "/nix/store/s9wpkkhhzss2gcfmmcjkbhdhl1qxki6g-nano-7.2/share/nano/*.nanorc"
```

I likely noticed it through the size increase.

We can just set the enable option by default to true, to keep complexity low.
