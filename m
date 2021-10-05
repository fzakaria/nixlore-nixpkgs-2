From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] telepresence: 0.108 -> 0.109
Date: Tue, 05 Oct 2021 08:36:21 +0000
Message-ID: <140580.rc722014705@nixpkgs.nixlore.dev>
In-Reply-To: <140580.patch.fb0c1c231fce@nixpkgs.nixlore.dev>
References: <140580@nixpkgs.nixlore.dev> <140580.patch.fb0c1c231fce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140580#discussion_r722014705
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/telepresence/default.nix b/pkgs/tools/networking/telepresence/default.nix
> @@ -3,32 +3,18 @@
> [...]
> -        };
> -
> -        SETUPTOOLS_SCM_PRETEND_VERSION="${sshuttleTelepresenceRev}";
> -
> -        postPatch = "rm sshuttle/tests/client/test_methods_nat.py";
> +  sshuttle-telepresence = lib.overrideDerivation sshuttle (p: {
>          postInstall = "mv $out/bin/sshuttle $out/bin/sshuttle-telepresence";
>        });

```suggestion
  sshuttle-telepresence = lib.overrideDerivation sshuttle (p: {
    postInstall = "mv $out/bin/sshuttle $out/bin/sshuttle-telepresence";
  });
```
