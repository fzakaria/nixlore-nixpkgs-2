From: "KyleOndy" <KyleOndy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.tmux-fzf: init at unstable-2020-11-12
Date: Sat, 14 Nov 2020 13:42:57 +0000
Message-ID: <95275.rc523421157@nixpkgs.nixlore.dev>
In-Reply-To: <95275.rc522817362@nixpkgs.nixlore.dev>
References: <95275@nixpkgs.nixlore.dev> <95275.rc522817362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95275#discussion_r523421157
X-GitHub-Login: KyleOndy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -377,6 +377,17 @@ in rec {
>      };
>    };
>  
> +  tmux-fzf = mkDerivation {
> +    pluginName = "tmux-fzf";

I'm happy to do that work; I am just curious how complete this should be? Feel free to reroute me to a more general forum for this if appropriate.

Should I patch all instances on binary calls to use the executable in the nix store? `grep`? `xargs`? The calls to `tmux` itself?

This is where my lack of deeper knowledge of nix come in, and I admit I have not finished RTFM, so if that is the right move, let me know.

If the system is going to resolve the binary to the nix store eventually, what is the reason or patching the script directly? If the purpose is to ensure the binary is available, shouldn't that be resolved with a [dependeny](https://github.com/NixOS/nixpkgs/blob/440c5808a18980909ca2eb349d4819d266967e49/pkgs/misc/tmux-plugins/default.nix#L76)?

----

```
> which fzf
/home/kyle/.nix-profile/bin/fzf

> ls -l /home/kyle/.nix-profile/bin/fzf
lrwxrwxrwx 1 root root 69 Dec 31  1969 /home/kyle/.nix-profile/bin/fzf -> /nix/store/8ppzzf9lnnpdccmm9bdk8miadpvxfwi3-home-manager-path/bin/fzf

> ls -l /nix/store/8ppzzf9lnnpdccmm9bdk8miadpvxfwi3-home-manager-path/bin/fzf
lrwxrwxrwx 1 root root 62 Dec 31  1969 /nix/store/8ppzzf9lnnpdccmm9bdk8miadpvxfwi3-home-manager-path/bin/fzf -> /nix/store/gklqlnxfhx5rrphdx1mjvxmmi597khc8-fzf-0.24.3/bin/fzf
```
