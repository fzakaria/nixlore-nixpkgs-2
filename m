From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtree: 3.1.0 -> 3.1.1
Date: Thu, 06 Jul 2023 11:44:33 +0000
Message-ID: <241100.rc1254320709@nixpkgs.nixlore.dev>
In-Reply-To: <241100.patch.aec3288ba14e@nixpkgs.nixlore.dev>
References: <241100@nixpkgs.nixlore.dev> <241100.patch.aec3288ba14e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241100#discussion_r1254320709
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/libtree/default.nix b/pkgs/development/tools/misc/libtree/default.nix
> @@ -1,36 +1,42 @@
> [...]
> +  passthru.tests = {
> +    version = testers.testVersion {
> +      package = libtree;
> +      command = "libtree --version";
> +      version = finalAttrs.version;
> +    };
> +    checkCoreUtils = self: runCommand "${finalAttrs.pname}-ls-test" {
> +      buildInputs = [ self coreutils dieHook ];

```suggestion
      nativeBuildInputs = [ self coreutils dieHook ];
```
