From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixd: init at 1.0.0
Date: Mon, 12 Jun 2023 01:40:24 +0000
Message-ID: <236675.rc1225996269@nixpkgs.nixlore.dev>
In-Reply-To: <236675.patch.51bf16b643df@nixpkgs.nixlore.dev>
References: <236675@nixpkgs.nixlore.dev> <236675.patch.51bf16b643df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236675#discussion_r1225996269
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/nixd/default.nix b/pkgs/development/tools/language-servers/nixd/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +  CXXFLAGS = "-include ${nix.dev}/include/nix/config.h";
> +
> +  doCheck = true;
> +
> +  checkPhase = ''
> +    dirs=(store var var/nix var/log/nix etc home)
> +
> +    for dir in $dirs; do

```suggestion
    for dir in (store var var/nix var/log/nix etc home); do
```
