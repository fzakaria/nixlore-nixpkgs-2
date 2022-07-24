From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_puppet-bolt:_3.19.0_=E2=86=92_3.24.0?=
Date: Sun, 24 Jul 2022 16:12:23 +0000
Message-ID: <181926.rc928280565@nixpkgs.nixlore.dev>
In-Reply-To: <181926.patch.01c43cf3252e@nixpkgs.nixlore.dev>
References: <181926@nixpkgs.nixlore.dev> <181926.patch.01c43cf3252e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181926#discussion_r928280565
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/puppet/puppet-bolt/default.nix b/pkgs/tools/admin/puppet/puppet-bolt/default.nix
> @@ -1,13 +1,36 @@
> [...]
>    '';
> +
> +  passthru.tests.version = testers.testVersion {
> +    package = puppet-bolt;
> +    version = (import ./gemset.nix).bolt.version;
> +  };
> +
> +  passthru.updateScript = bundlerUpdateScript "puppet-bolt";

```suggestion
  passthru= {
    tests.version = testers.testVersion {
      package = puppet-bolt;
      version = (import ./gemset.nix).bolt.version;
    };
    updateScript = bundlerUpdateScript "puppet-bolt";
  };
```
