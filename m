From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: use structural settings
Date: Wed, 26 Jan 2022 13:02:46 +0000
Message-ID: <139075.rc792613676@nixpkgs.nixlore.dev>
In-Reply-To: <139075.patch.4a9d9928dc01@nixpkgs.nixlore.dev>
References: <139075@nixpkgs.nixlore.dev> <139075.patch.4a9d9928dc01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139075#discussion_r792613676
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/hydra/default.nix b/nixos/modules/services/continuous-integration/hydra/default.nix
> @@ -277,16 +275,21 @@ in
> [...]
> -      # has so many GC roots.
> -      gc-check-reachability = false
> -    '';
> +    nix.settings = mkMerge [
> +      {
> +        keep-outputs = true;
> +        keep-derivations = true;
> +        nix.settings.trusted-users = [ "hydra-queue-runner" ];

```suggestion
        trusted-users = [ "hydra-queue-runner" ];
```

Although hydra is about to be removed iiuc.
