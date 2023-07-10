From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: add support for plugins on darwin
Date: Mon, 10 Jul 2023 15:28:09 +0000
Message-ID: <242562.rc1258438004@nixpkgs.nixlore.dev>
In-Reply-To: <242562.patch.9e6b7f92bee1@nixpkgs.nixlore.dev>
References: <242562@nixpkgs.nixlore.dev> <242562.patch.9e6b7f92bee1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242562#discussion_r1258438004
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/plugins/specialPlugins.nix b/pkgs/applications/editors/jetbrains/plugins/specialPlugins.nix
> @@ -4,17 +4,17 @@
>  {
>    "631" = {
>      # Python
> -    nativeBuildInputs = [ autoPatchelfHook ];
> +    nativeBuildInputs = lib.optionals stdenv.isLinux [ autoPatchelfHook ];

This and the other spots where this occurs in this file can be simplified with

```suggestion
    nativeBuildInputs = lib.optional stdenv.isLinux autoPatchelfHook;
```
