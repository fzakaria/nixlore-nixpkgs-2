From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lib/make-disk-image.nix: support content mode and ownership
Date: Fri, 04 Dec 2020 19:14:01 +0000
Message-ID: <104292.rc536321248@nixpkgs.nixlore.dev>
In-Reply-To: <104292.rc535431131@nixpkgs.nixlore.dev>
References: <104292@nixpkgs.nixlore.dev> <104292.rc535431131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104292#discussion_r536321248
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
> @@ -284,6 +297,21 @@ in pkgs.vmTools.runInLinuxVM (
> [...]
> +      groups_=(${concatStringsSep " " groups})
> +      for ((i = 0; i < ''${#targets_[@]}; i++)); do
> +        target="''${targets_[$i]}"
> +        user="''${users_[$i]}"
> +        group="''${groups_[$i]}"
> +        if [ -n "$user$group" ]; then
> +          # We have to nixos-enter since we need to use the user and group of the VM
> +          nixos-enter --root $mountPoint -- chown -R "$user:$group" "$target"

You're right, I missed this part of the chown docs:

> If a colon but no group name follows the user name, that user is  made  the
> owner  of  the files **and the group of the files is changed to that user's login group**

At this point couldn't we just add another if and mirror the etc.*.uid/gid behaviour? I don't think this will have any problematic cases:

```sh
if [ -n $group ]; then
  chown $user:$group $file
else
  if [ -n $user ]; then
    chown $user $file
  fi
fi
```
