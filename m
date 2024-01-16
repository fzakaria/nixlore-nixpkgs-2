From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/system-path: convert environment.systemPackages to an attrset
Date: Tue, 16 Jan 2024 12:00:08 +0000
Message-ID: <255086.rc1453329606@nixpkgs.nixlore.dev>
In-Reply-To: <255086.patch.4c10a51fd2bd@nixpkgs.nixlore.dev>
References: <255086@nixpkgs.nixlore.dev> <255086.patch.4c10a51fd2bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255086#discussion_r1453329606
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
> @@ -6,50 +6,209 @@
> [...]
> +                          if defs == [] then abort "This case should never happen."
> +                          else if length defs == 1 then (head defs).value
> +                          else
> +                            lib.foldl' (sum: el: lib.max sum el.value) (head defs).value (tail defs);
> +                      });
> +                      default = outerConfig.package.${name}.meta.priority or null;
> +                      defaultText = ''
> +                        The meta.priority value of the package, or null if there is no priority assigned.

Could you describe the effect of `priority`?
E.g. what does a large value do? Do packages without a priority have a default priority?
I think you could link to https://nixos.org/manual/nixpkgs/stable/#var-meta-priority, but that doc isn't much better.
Maybe this? https://nixos.org/manual/nix/stable/command-ref/nix-env/install.html?highlight=priority#description

I think it'd be ok to copy some of this information, because
 - NixOS/nixpkgs duplicates this logic anyway
 - It's not going to change in Nix, because that'd break profiles for no good reason
