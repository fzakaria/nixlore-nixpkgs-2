From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] less: improve default settings
Date: Sun, 03 Oct 2021 14:24:10 +0000
Message-ID: <139988.rc720836507@nixpkgs.nixlore.dev>
In-Reply-To: <139988.rc720806713@nixpkgs.nixlore.dev>
References: <139988@nixpkgs.nixlore.dev> <139988.rc720806713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139988#discussion_r720836507
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/less.nix b/nixos/modules/programs/less.nix
> @@ -111,7 +112,7 @@ in
>      environment.systemPackages = [ pkgs.less ];
>  
>      environment.variables = {
> -      LESSKEY_SYSTEM = toString lessKey;
> +      LESSKEYIN_SYSTEM = toString lessKey;

I'm a little hesitant to do that because then this change would affect non-NixOS users too, overriding any `LESSKEYIN_SYSTEM` they might have set in the host OS.
