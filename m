From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openjdk18: init at 18+37
Date: Mon, 28 Mar 2022 19:01:15 +0000
Message-ID: <165354.c1081025849@nixpkgs.nixlore.dev>
In-Reply-To: <165354@nixpkgs.nixlore.dev>
References: <165354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165354#issuecomment-1081025849
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error when running `nixpkgs-review pr 165354` on darwin:
```
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/165354/head:refs/nixpkgs-review/1
remote: Enumerating objects: 1004, done.
remote: Counting objects: 100% (566/566), done.
remote: Compressing objects: 100% (181/181), done.
remote: Total 304 (delta 218), reused 181 (delta 108), pack-reused 0
Receiving objects: 100% (304/304), 81.97 KiB | 1.91 MiB/s, done.
Resolving deltas: 100% (218/218), completed with 82 local objects.
From https://github.com/NixOS/nixpkgs
   b27a002344d..f7ccecfe39c  master                -> refs/nixpkgs-review/0
 + 3f171a9e885...ae8d50bb213 refs/pull/165354/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /Users/wcohen/.cache/nixpkgs-review/pr-165354/nixpkgs f7ccecfe39c4ffb339ef479661e9e1945b7bed15
Preparing worktree (detached HEAD f7ccecfe39c)
Updating files: 100% (30073/30073), done.
HEAD is now at f7ccecfe39c Merge pull request #166061 from SuperSandro2000/sshuttle
$ nix-env --option system x86_64-darwin -f /Users/wcohen/.cache/nixpkgs-review/pr-165354/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit --no-ff ae8d50bb213d092a351a212dd7336fb13eada667
Auto-merging pkgs/top-level/all-packages.nix
Auto-merging pkgs/top-level/java-packages.nix
Automatic merge went well; stopped before committing as requested
$ nix-env --option system x86_64-darwin -f /Users/wcohen/.cache/nixpkgs-review/pr-165354/nixpkgs -qaP --xml --out-path --show-trace --meta
error: attribute 'openj9' missing

       at /Users/wcohen/.cache/nixpkgs-review/pr-165354/nixpkgs/pkgs/development/compilers/adoptopenjdk-bin/jdk17-darwin.nix:10:63:

            9|   jdk-openj9 = import ./jdk-darwin-base.nix { sourcePerArch = sources.openjdk17.mac.jdk.openj9; };
           10|   jre-openj9 = import ./jdk-darwin-base.nix { sourcePerArch = sources.openjdk17.mac.jre.openj9; };
             |                                                               ^
           11| }

       … while evaluating the attribute 'name'

       at /Users/wcohen/.cache/nixpkgs-review/pr-165354/nixpkgs/pkgs/development/compilers/adoptopenjdk-bin/jdk-darwin-base.nix:13:3:

           12|     result = stdenv.mkDerivation {
           13|   name = if sourcePerArch.packageType == "jdk"
             |   ^
           14|     then "adoptopenjdk-${sourcePerArch.vmType}-bin-${sourcePerArch.${cpuName}.version}"
https://github.com/NixOS/nixpkgs/pull/165354 failed to build
$ git worktree prune
```
