From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentofu: init at v1.6.0-alpha1
Date: Fri, 29 Sep 2023 11:56:52 +0000
Message-ID: <256307.rc1341276581@nixpkgs.nixlore.dev>
In-Reply-To: <256307.patch.7a9c41090e11@nixpkgs.nixlore.dev>
References: <256307@nixpkgs.nixlore.dev> <256307.patch.7a9c41090e11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256307#discussion_r1341276581
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/opentofu/default.nix b/pkgs/applications/networking/cluster/opentofu/default.nix
> @@ -0,0 +1,173 @@
> [...]
> +
> +    passthru = {
> +      inherit plugins withPlugins;
> +      tests = { inherit opentofu_plugins_test; };
> +    };
> +
> +    postInstall = ''
> +        # https://github.com/posener/complete/blob/9a4745ac49b29530e07dc2581745a218b646b7a3/cmd/install/bash.go#L8

You probably don't have to change this, but IIRC it's an antipattern to have comments in multi-line strings when avoidable, because changing/moving them means you have to rebuild.
```suggestion
    # https://github.com/posener/complete/blob/9a4745ac49b29530e07dc2581745a218b646b7a3/cmd/install/bash.go#L8
    postInstall = ''
```
