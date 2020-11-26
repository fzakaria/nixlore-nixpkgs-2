From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ytt: init at 0.30.0
Date: Thu, 26 Nov 2020 21:55:44 +0000
Message-ID: <105071.rc531234940@nixpkgs.nixlore.dev>
In-Reply-To: <105071.patch.608665f526b7@nixpkgs.nixlore.dev>
References: <105071@nixpkgs.nixlore.dev> <105071.patch.608665f526b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105071#discussion_r531234940
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ytt/default.nix b/pkgs/development/tools/ytt/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    owner = "vmware-tanzu";
> +  };
> +  vendorSha256 = null;
> +
> +  # on v0.30.0 YAML marshalling tests fail without consequence for ytt itself
> +  checkPhase = "";
> +  preFixup = ''
> +    rm -f $out/bin/ytt-lambda-website

```suggestion
    rm $out/bin/ytt-lambda-website
```

Otherwise we won't notice when something changes.
