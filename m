From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mods: 0.1.1 -> 0.2.0
Date: Fri, 07 Jul 2023 05:59:53 +0000
Message-ID: <241415.rc1255282143@nixpkgs.nixlore.dev>
In-Reply-To: <241415.patch.17533481fa18@nixpkgs.nixlore.dev>
References: <241415@nixpkgs.nixlore.dev> <241415.patch.17533481fa18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241415#discussion_r1255282143
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mods/default.nix b/pkgs/tools/misc/mods/default.nix
> @@ -29,6 +29,7 @@ buildGoModule rec {
>  
>      tests.version = testers.testVersion {
>        package = mods;
> +      command = "export HOME=$(mktemp -d); mods -v";

```suggestion
      command = "HOME=$(mktemp -d) mods -v";
```
