From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 15.2.0 -> 15.2.1
Date: Fri, 29 Jul 2022 13:59:29 +0000
Message-ID: <183282.r1055613866@nixpkgs.nixlore.dev>
In-Reply-To: <183282@nixpkgs.nixlore.dev>
References: <183282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183282#pullrequestreview-1055613866
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think zimbatm meant to replace the hashes with `lib.fakeSha256` temporarily and it would complain about the mismatch between the expected (i.e. `fakeSha256`) and the actual hash (i.e. gitlab-runner 15.2.1 hash). This method is described in the nixpkgs manual [there](https://nixos.org/manual/nixpkgs/stable/#sec-source-hashes).

```
error: hash mismatch in fixed-output derivation '/nix/store/1w07ywabj2cb27xgdifi6rsfnqaiyy1a-source.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-HaFxMNREHTtnbIuQUXCinhd4lhcnkLkacLczeySsfWQ=
error: 1 dependencies of derivation '/nix/store/g08aq08x3f97mhr6x0kxy9v9wjw0mk9v-gitlab-runner-15.2.1.drv' failed to build
```

```
error: hash mismatch in fixed-output derivation '/nix/store/mfqby0ynccd8m8chb7z4bxl15symy4bw-gitlab-runner-15.2.1-go-modules.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-weT4Ed/VNTLovxUu2xCdHDqxY7v/5Wi3WsWlNDWYLLc=
error: 1 dependencies of derivation '/nix/store/6zjmz7l99293nq3z9s7mbwlixbvmnrzr-gitlab-runner-15.2.1.drv' failed to build
```

The overall diff would be:
```diff
diff --git a/pkgs/development/tools/continuous-integration/gitlab-runner/default.nix b/pkgs/development/tools/continuous-integration/gitlab-runner/default.nix
index b97e02dba0e..bd1e4c5db29 100644
--- a/pkgs/development/tools/continuous-integration/gitlab-runner/default.nix
+++ b/pkgs/development/tools/continuous-integration/gitlab-runner/default.nix
@@ -14,13 +14,13 @@ buildGoModule rec {
     "-X ${commonPackagePath}.REVISION=v${version}"
   ];
 
-  vendorSha256 = "sha256-0lp4Hd6j7G59clWxLfz8GfQEmpXmhuGzmgX2ws/VJeQ=";
+  vendorSha256 = "sha256-weT4Ed/VNTLovxUu2xCdHDqxY7v/5Wi3WsWlNDWYLLc=";
 
   src = fetchFromGitLab {
     owner = "gitlab-org";
     repo = "gitlab-runner";
     rev = "v${version}";
-    sha256 = "sha256-1OflKz8AV8vSCkNBWGteIbXqbueAYNeAdp9nL3lgD8A=";
+    sha256 = "sha256-HaFxMNREHTtnbIuQUXCinhd4lhcnkLkacLczeySsfWQ=";
   };
 
   patches = [
```
