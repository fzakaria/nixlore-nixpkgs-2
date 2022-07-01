From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/modules/flake/source-info: new module
Date: Fri, 01 Jul 2022 13:30:04 +0000
Message-ID: <179772.rc911965312@nixpkgs.nixlore.dev>
In-Reply-To: <179772.patch.a2ec1c5fca5f@nixpkgs.nixlore.dev>
References: <179772@nixpkgs.nixlore.dev> <179772.patch.a2ec1c5fca5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179772#discussion_r911965312
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/flake/source-info.nix b/nixos/modules/flake/source-info.nix
> @@ -0,0 +1,31 @@
> [...]
> +        re-deployments if the flake repository changes but the
> +        specific system configuration does not change.
> +      '';
> +    };
> +  };
> +
> +  config = {
> +    system.configurationRevision = mkIf (sourceInfo ? rev) sourceInfo.rev;

Can we set it to `"dirty"` when we see that `sourceInfo` is from git but does not have `rev`?
We don't have a `type`-like attribute in there (yet?), but the presence of `submodules` should give it away.
