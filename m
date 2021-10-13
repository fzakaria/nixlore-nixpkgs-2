From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] preload: init at 0.6.4
Date: Wed, 13 Oct 2021 22:37:20 +0000
Message-ID: <141583.rc728495918@nixpkgs.nixlore.dev>
In-Reply-To: <141583.patch.ed2b4b3cd715@nixpkgs.nixlore.dev>
References: <141583@nixpkgs.nixlore.dev> <141583.patch.ed2b4b3cd715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141583#discussion_r728495918
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/preload/default.nix b/pkgs/misc/preload/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +  dopredict = "default_dopredict";
> +  autosave = "default_autosave";
> +  mapprefix = "/usr/;/lib;/var/cache/;!/";
> +  exeprefix = "!/usr/sbin/;!/usr/local/sbin/;/usr/;!/";
> +  processes = "default_maxprocs";
> +  sortstrategy = "default_sortstrategy";
> +
> +  patchPhase = ''

avoid overriding phases 
```suggestion
  postPatch = ''
```
