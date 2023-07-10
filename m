From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: add support for plugins on darwin
Date: Mon, 10 Jul 2023 15:30:24 +0000
Message-ID: <242562.rc1258440826@nixpkgs.nixlore.dev>
In-Reply-To: <242562.patch.9e6b7f92bee1@nixpkgs.nixlore.dev>
References: <242562@nixpkgs.nixlore.dev> <242562.patch.9e6b7f92bee1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242562#discussion_r1258440826
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/plugins/default.nix b/pkgs/applications/editors/jetbrains/plugins/default.nix
> @@ -89,14 +89,15 @@ rec {
>        passthru.plugins = plugins ++ (ide.plugins or [ ]);
>        newPlugins = plugins;
>        disallowedReferences = [ ide ];
> -      nativeBuildInputs = [ autoPatchelfHook ] ++ (ide.nativeBuildInputs or [ ]);
> +      nativeBuildInputs = (if !stdenv.isDarwin then [ autoPatchelfHook ] else []) ++ (ide.nativeBuildInputs or [ ]);

This can also be simplified to
```suggestion
      nativeBuildInputs = (lib.optional stdenv.isLinux autoPatchelfHook) ++ (ide.nativeBuildInputs or [ ]);
```
