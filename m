From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: don't try restart deleted sockets
Date: Fri, 12 Mar 2021 10:38:15 +0000
Message-ID: <115927.rc593074505@nixpkgs.nixlore.dev>
In-Reply-To: <115927.patch.77b7d29bf83b@nixpkgs.nixlore.dev>
References: <115927@nixpkgs.nixlore.dev> <115927.patch.77b7d29bf83b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115927#discussion_r593074505
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -243,9 +243,13 @@ sub fingerprintUnit {
> [...]
> -                                    $socketActivated = 1;
> +                                    # Only restart sockets that actually
> +                                    # exist in new configuration:
> +                                    if (-e "$out/etc/systemd/system/$socket") {
> +                                        $unitsToStart{$socket} = 1;
> +                                        recordUnit($startListFile, $socket);
> +                                        $socketActivated = 1;
> +                                    }

I am getting this error

```
building the system configuration...
trace: Warning: `stdenv.lib` is deprecated and will be removed in the next release. Please use `lib` instead. For more information see https://github.com/NixOS/nixpkgs/issues/108938
Global symbol "%unitsToStartFiltered" requires explicit package name (did you forget to declare "my %unitsToStartFiltered"?) at /nix/store/wp90mv7gm6fbdghnsmlyni3wnxzz7pnz-nixos-system-eve-21.05.20210312.fdc5e28/bin/switch-to-configuration line 462.
Execution of /nix/store/wp90mv7gm6fbdghnsmlyni3wnxzz7pnz-nixos-system-eve-21.05.20210312.fdc5e28/bin/switch-to-configuration aborted due to compilation errors.
warning: error(s) occurred while switching to the new configuration
building the system configuration...
Global symbol "%unitsToStartFiltered" requires explicit package name (did you forget to declare "my %unitsToStartFiltered"?) at /nix/store/wp90mv7gm6fbdghnsmlyni3wnxzz7pnz-nixos-system-eve-21.05.20210312.fdc5e28/bin/switch-to-configuration line 462.
Execution of /nix/store/wp90mv7gm6fbdghnsmlyni3wnxzz7pnz-nixos-system-eve-21.05.20210312.fdc5e28/bin/switch-to-configuration aborted due to compilation errors.
warning: error(s) occurred while switching to the new configuration
```

I am using nix flakes as well in case this makes a difference.
