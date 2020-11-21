From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] influxdb2: init at v2.0.2
Date: Sat, 21 Nov 2020 18:36:49 +0000
Message-ID: <104484.rc528228353@nixpkgs.nixlore.dev>
In-Reply-To: <104484.patch.7c996889fbc9@nixpkgs.nixlore.dev>
References: <104484@nixpkgs.nixlore.dev> <104484.patch.7c996889fbc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104484#discussion_r528228353
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/influxdb2/default.nix b/pkgs/servers/nosql/influxdb2/default.nix
> @@ -0,0 +1,125 @@
> [...]
> +    # ask for submodules (to force the use of fetchGit) and tell it to
> +    # leave .git in place. A shallow clone is fine though.
> +    fetchSubmodules = true;
> +    leaveDotGit = true;
> +  };
> +
> +  ui = mkYarnPackage {
> +    src = src;

If the ui folder is self-contained, you could use:
```suggestion
    src = "${src}/ui";
```
and avoid a bunch of complexity below
