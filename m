From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/k3s: improve zfs/docker support
Date: Fri, 09 Apr 2021 17:15:00 +0000
Message-ID: <118801.rc610787725@nixpkgs.nixlore.dev>
In-Reply-To: <118801.patch.03582eb6e3c6@nixpkgs.nixlore.dev>
References: <118801@nixpkgs.nixlore.dev> <118801.patch.03582eb6e3c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118801#discussion_r610787725
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -41,8 +41,12 @@ in
> [...]
>        type = types.bool;
> -      default = false;
> -      description = "Use docker to run containers rather than the built-in containerd.";
> +      default = config.boot.zfs.enabled;
> +      defaultText = "config.boot.zfs.enabled";
> +      description = ''
> +        Use docker to run containers rather than the built-in containerd.
> +        If zfs is used k3s defaults to docker k3s's containerd does not support zfs.

```suggestion
        If zfs is used, k3s defaults to docker because k3s's containerd does not support zfs.
```
