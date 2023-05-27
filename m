From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxd: 5.13 -> 5.14
Date: Sat, 27 May 2023 15:48:06 +0000
Message-ID: <234263.rc1208046086@nixpkgs.nixlore.dev>
In-Reply-To: <234263.patch.874d79d4757d@nixpkgs.nixlore.dev>
References: <234263@nixpkgs.nixlore.dev> <234263.patch.874d79d4757d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234263#discussion_r1208046086
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/lxd/default.nix b/pkgs/tools/admin/lxd/default.nix
> @@ -98,6 +98,7 @@ buildGoModule rec {
>  
>    passthru.tests.lxd = nixosTests.lxd;
>    passthru.tests.lxd-nftables = nixosTests.lxd-nftables;
> +  passthru.updateScript = ./update.sh;

I think we can use `gitUpdater`
```suggestion
  passthru.updateScript = gitUpdater {
    url = "https://github.com/lxc/lxd.git";
    rev-prefix = "lxd-";
  };
```
