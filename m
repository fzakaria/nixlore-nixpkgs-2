From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: Allow configuring sidekiq processes
Date: Mon, 05 Dec 2022 17:31:14 +0000
Message-ID: <202408.rc1039886793@nixpkgs.nixlore.dev>
In-Reply-To: <202408.patch.f5470fefa9bf@nixpkgs.nixlore.dev>
References: <202408@nixpkgs.nixlore.dev> <202408.patch.f5470fefa9bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202408#discussion_r1039886793
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -100,6 +102,37 @@ let
>      eval -- "\$@"
>    '';
>  
> +  sidekiqUnits = lib.attrsets.mapAttrs' (name: processCfg:
> +    lib.nameValuePair "mastodon-sidekiq-${name}" (let
> +      jobClassArgs = lib.concatStringsSep " " (builtins.map (c: "-q ${c}") processCfg.jobClasses);
> +      jobClassLabel = lib.concatStringsSep " " ([""] ++ processCfg.jobClasses);

```suggestion
      jobClassLabel = toString processCfg.jobClasses;
```

This should do the same job as it inserts spaces inbetween the entries.
