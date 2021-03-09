From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS: services.{openiscsi, target}, boot.iscsi-initiator: init
Date: Tue, 09 Mar 2021 21:08:22 +0000
Message-ID: <115590.rc590720577@nixpkgs.nixlore.dev>
In-Reply-To: <115590.patch.d48e871ec0ef@nixpkgs.nixlore.dev>
References: <115590@nixpkgs.nixlore.dev> <115590.patch.d48e871ec0ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115590#discussion_r590720577
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/iscsi-root.nix b/nixos/tests/iscsi-root.nix
> @@ -0,0 +1,166 @@
> [...]
> +                device = "/dev/sda";
> +                options = [ "_netdev" ];
> +              };
> +            };
> +
> +            services.openiscsi = {
> +              enable = true;
> +              name = initiatorName;

This doesn't need to be set, does it? Why can this even be set? Shouldn't this conflict with https://github.com/NixOS/nixpkgs/pull/115590/files#diff-ac6c7fcd6eac914a135de918524bd345db855c25ac7563fe066cf2a550182544R126? Maybe not, because it's being set to the same value?
