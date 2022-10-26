From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lf: fix panic error on systems where user is not in /etc/passwd
Date: Wed, 26 Oct 2022 20:20:14 +0000
Message-ID: <196614.rc1006148954@nixpkgs.nixlore.dev>
In-Reply-To: <196614.patch.9252229990ff@nixpkgs.nixlore.dev>
References: <196614@nixpkgs.nixlore.dev> <196614.patch.9252229990ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196614#discussion_r1006148954
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/file-managers/lf/default.nix b/pkgs/applications/file-managers/lf/default.nix
> @@ -17,6 +21,10 @@ buildGoModule rec {
>  
>    ldflags = [ "-s" "-w" "-X main.gVersion=r${version}" ];
>  
> +  # Force the use of the pure-go implementation of the os/user library.
> +  # Relevant issue: https://github.com/gokcehan/lf/issues/191
> +  tags = lib.optionals (! stdenv.isDarwin) [ "osusergo" ];

```suggestion
  tags = lib.optionals (!stdenv.isDarwin) [ "osusergo" ];
```
