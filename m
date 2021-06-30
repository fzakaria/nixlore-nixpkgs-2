From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apio: init at 0.7.4
Date: Wed, 30 Jun 2021 01:39:14 +0000
Message-ID: <128547.rc661069732@nixpkgs.nixlore.dev>
In-Reply-To: <128547.patch.db7aa804f52a@nixpkgs.nixlore.dev>
References: <128547@nixpkgs.nixlore.dev> <128547.patch.db7aa804f52a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128547#discussion_r661069732
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/apio/default.nix b/pkgs/development/tools/misc/apio/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    # This leads to an error like "Error: Invalid version string: '1.0.24.dev114+g97f6353'"
> +    # when executing "apio upload" for a TinyFPGA.
> +    # Replace the dot with a dash to work around this problem.
> +    substituteInPlace apio/managers/scons.py --replace \
> +        'version = semantic_version.Version(pkg_version)' \
> +        'version = semantic_version.Version(pkg_version.replace(".dev", "-dev"))'
> +
> +    runHook postPatch

```suggestion
```
