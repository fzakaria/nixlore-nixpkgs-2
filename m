From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: Allow remote building when using flakes
Date: Fri, 16 Apr 2021 09:57:18 +0000
Message-ID: <119540.rc614716518@nixpkgs.nixlore.dev>
In-Reply-To: <119540.patch.fa827f3f6246@nixpkgs.nixlore.dev>
References: <119540@nixpkgs.nixlore.dev> <119540.patch.fa827f3f6246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119540#discussion_r614716518
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -315,11 +358,17 @@ fi
> [...]
> +fi
>  
>  cleanup() {
>      for ctrl in "$tmpDir"/ssh-*; do
>          ssh -o ControlPath="$ctrl" -O exit dummyhost 2>/dev/null || true
>      done
> +    if [ -n "$buildHost" -a -n "$flake" ]; then
> +        buildHostCmd rm -rf "$tmpDir"

```
+ ssh -o ControlMaster=auto -o ControlPath=/tmp/nixos-rebuild.fEtksJ/ssh-%n -o ControlPersist=60 monitor sudo -- nix-env -p /nix/var/nix/profiles/system --set /tmp/nixos-rebuild.fEtksJ/result
error: getting status of '/tmp/nixos-rebuild.fEtksJ/result': No such file or directory
+ cleanup
+ for ctrl in "$tmpDir"/ssh-*
+ ssh -o ControlPath=/tmp/nixos-rebuild.fEtksJ/ssh-monitor -O exit dummyhost
+ '[' -n monitor -a -n git+file:///home/asymmetric/code/foo ']'
+ buildHostCmd rm -rf /tmp/nixos-rebuild.fEtksJ
+ '[' -z monitor ']'
+ '[' -n '' ']'
+ ssh -o ControlMaster=auto -o ControlPath=/tmp/nixos-rebuild.fEtksJ/ssh-%n -o ControlPersist=60 monitor sudo -- rm -rf /tmp/nixos-rebuild.fEtksJ
```

Note the `ControlPath=/tmp/nixos-rebuild.fEtksJ/ssh-%n`, rather than `/tmp/nixos-rebuild.fEtksJ/ssh-monitor` . It asked for the SSH key's password again, likely because of the call to `-O exit` above.
