From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Tue, 05 Dec 2023 22:11:47 +0000
Message-ID: <105910.rc1416336934@nixpkgs.nixlore.dev>
In-Reply-To: <105910.rc1414586478@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev> <105910.rc1414586478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#discussion_r1416336934
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -68,6 +69,14 @@ while [ "$#" -gt 0 ]; do
>        --rollback)
>          rollback=1
>          ;;
> +      --generation)
> +        if [ $# -eq 0 ]; then
> +            log "Must provide a generation number"
> +            log "Usage: \`$(basename "$0") ${action:-switch} --generation <NUMBER>'"

I could not reproduce the building of the current configuration.nix in the tests, as this passes, which I think is what you mean:
```diff
diff --git a/nixos/tests/nixos-rebuild-switch.nix b/nixos/tests/nixos-rebuild-switch.nix
index b9ed2954299a..e5f3e378ad73 100644
--- a/nixos/tests/nixos-rebuild-switch.nix
+++ b/nixos/tests/nixos-rebuild-switch.nix
@@ -84,12 +84,15 @@ import ./make-test-python.nix ({ pkgs, ... }: {

       with subtest("Create generation 3"):
           ${createConfig "3"}
-          machine.succeed("nixos-rebuild switch")
+          out = machine.succeed("nixos-rebuild switch 2>&1")
+          assert "building the system configuration..." in out
           ${testForBootGeneration "3"}
           ${testForActiveGeneration "3"}

       with subtest("must switch to `--generation 1`"):
-          machine.succeed("nixos-rebuild switch --generation 1")
+          ${createConfig "4"}
+          out = machine.succeed("nixos-rebuild switch --generation 1 2>&1")
+          assert "building the system configuration..." not in out
           ${testForBootGeneration "1"}
           ${testForActiveGeneration "1"}
```
Did I misunderstand you or do you have a reproduction by any chance?
