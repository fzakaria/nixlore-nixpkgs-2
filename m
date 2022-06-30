From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/qemu-vm: allow custom partition- and filesystem layouts
Date: Thu, 30 Jun 2022 19:28:29 +0000
Message-ID: <178531.rc911379371@nixpkgs.nixlore.dev>
In-Reply-To: <178531.patch.87cd533a3287@nixpkgs.nixlore.dev>
References: <178531@nixpkgs.nixlore.dev> <178531.patch.87cd533a3287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178531#discussion_r911379371
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -930,7 +945,7 @@ in
>          };
>      in
>        mkVMOverride (cfg.fileSystems //
> -      {
> +      (if cfg.useDefaultFilesystems then {

We usually do

```suggestion
      optionalAttrs cfg.useDefaultFilesystems {
```

so you don't need the `else` clause or the `)`.
