From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin-builder: use port 31022 by default
Date: Wed, 14 Jun 2023 00:17:00 +0000
Message-ID: <236389.rc1228830429@nixpkgs.nixlore.dev>
In-Reply-To: <236389.rc1221394970@nixpkgs.nixlore.dev>
References: <236389@nixpkgs.nixlore.dev> <236389.rc1221394970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236389#discussion_r1228830429
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/macos-builder.nix b/nixos/modules/profiles/macos-builder.nix
> @@ -67,9 +67,9 @@ in
>         '';
>      };
>      hostPort = mkOption {
> -      default = 22;
> +      default = 31022;

Alternatively, we could not set a default port, and let the users configure this using an `override` or through the module system.

Although it would break the following command:

```
$ nix run nixpkgs#darwin.builder
```
