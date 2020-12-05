From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Startx improvements
Date: Sat, 05 Dec 2020 08:57:38 +0000
Message-ID: <100774.rc536576873@nixpkgs.nixlore.dev>
In-Reply-To: <100774.rc536405287@nixpkgs.nixlore.dev>
References: <100774@nixpkgs.nixlore.dev> <100774.rc536405287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100774#discussion_r536576873
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
> @@ -638,6 +638,7 @@ self: super:
>        if (!isDarwin)
>        then {
>          outputs = [ "out" "dev" ];
> +        patches = [ ./dont-create-logdir.patch ];

Yes, the commit message is very helpful. But its even nicer to have the "why" at a glance, without having to dig into it. It doesn't have to go into any detail, just `# the default logdir is outside the nix store and will not be accessible`.
