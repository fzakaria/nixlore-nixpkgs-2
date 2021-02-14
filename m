From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-compute-config: Reintroduce fetch-ssh-keys
Date: Sun, 14 Feb 2021 14:15:27 +0000
Message-ID: <110784.rc575815196@nixpkgs.nixlore.dev>
In-Reply-To: <110784.patch.95f96de78ed4@nixpkgs.nixlore.dev>
References: <110784@nixpkgs.nixlore.dev> <110784.patch.95f96de78ed4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110784#discussion_r575815196
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/google-compute-config.nix b/nixos/modules/virtualisation/google-compute-config.nix
> @@ -69,6 +69,30 @@ in
> [...]
> +    before = [ "sshd.service" ];
> +    after = [ "network-online.target" ];
> +    wants = [ "network-online.target" ];
> +
> +    serviceConfig = {
> +      Type = "oneshot";
> +      Environment = "PATH=${lib.makeBinPath [ pkgs.coreutils pkgs.wget ]}";
> +      ExecStart = pkgs.runCommand "fetch-nixops-ssh-keys" { } ''

```suggestion
      ExecStart = pkgs.runCommand "fetch-instance-ssh-keys" { } ''
```
