From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weston: add option to build demo-clients
Date: Fri, 10 Mar 2023 10:55:21 +0000
Message-ID: <220425.rc1132230517@nixpkgs.nixlore.dev>
In-Reply-To: <220425.patch.6b655779b6ed@nixpkgs.nixlore.dev>
References: <220425@nixpkgs.nixlore.dev> <220425.patch.6b655779b6ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220425#discussion_r1132230517
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/weston/default.nix b/pkgs/applications/window-managers/weston/default.nix
> @@ -32,7 +33,7 @@ stdenv.mkDerivation rec {
>      "-Dremoting=false" # TODO
>      "-Dpipewire=${lib.boolToString (pipewire != null)}"
>      "-Dimage-webp=${lib.boolToString (libwebp != null)}"
> -    "-Ddemo-clients=false"
> +    "-Ddemo-clients=${if buildDemo then "true" else "false"}"

```suggestion
    (lib.mesonBool "demo-clients" buildDemo)
```
