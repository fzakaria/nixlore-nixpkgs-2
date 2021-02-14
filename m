From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-compute-config: Reintroduce fetch-ssh-keys
Date: Sun, 14 Feb 2021 14:15:17 +0000
Message-ID: <110784.rc575815188@nixpkgs.nixlore.dev>
In-Reply-To: <110784.patch.95f96de78ed4@nixpkgs.nixlore.dev>
References: <110784@nixpkgs.nixlore.dev> <110784.patch.95f96de78ed4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110784#discussion_r575815188
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/google-compute-config.nix b/nixos/modules/virtualisation/google-compute-config.nix
> @@ -69,6 +69,30 @@ in
>    # GC has 1460 MTU
>    networking.interfaces.eth0.mtu = 1460;
>  
> +  systemd.services.fetch-nixops-ssh-keys = {

```suggestion
  systemd.services.fetch-instance-ssh-keys = {
```

This isn't nixops-specific per se. In theory, something else could also create these keys in the metadata. We could add a comment on top stating this is used by NixOps.
