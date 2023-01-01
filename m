From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Sun, 01 Jan 2023 21:04:19 +0000
Message-ID: <158486.rc1059794865@nixpkgs.nixlore.dev>
In-Reply-To: <158486.rc859983306@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev> <158486.rc859983306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r1059794865
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/singularity.nix b/nixos/modules/programs/singularity.nix
> @@ -3,32 +3,66 @@
> [...]
> +    };
>    };
> 
>    config = mkIf cfg.enable {
> -      environment.systemPackages = [ singularity ];
> -      security.wrappers.singularity-suid =
> -      { setuid = true;
> +    programs.singularity.packageOverriden = (cfg.package.override {

In the mean time, as Apptainer has deprecated the `* path` configuration directives, we'll need to inject `ldconfig` through the `defaultPath` in the upstream source code.

I just add the `defaultPathInputs` attribute to make the overriding easier:

```diff
-    postInstall = (a.postInstall or "") + ''
-      sed -i 's|.*ldconfig path =.*|ldconfig path = ${ldconfig}|' $out/etc/${projectName}/${projectName}.conf
-    '';
+    defaultPathInputs = (a.defaultPathInputs or [ ]) ++ [ ldconfig ];
```
