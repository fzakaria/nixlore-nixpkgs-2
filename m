From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_babashka:_1.1.173_=E2=86=92_1.2.174?=
Date: Fri, 17 Mar 2023 17:18:16 +0000
Message-ID: <221695.rc1140503890@nixpkgs.nixlore.dev>
In-Reply-To: <221695.patch.c863a1beecb4@nixpkgs.nixlore.dev>
References: <221695@nixpkgs.nixlore.dev> <221695.patch.c863a1beecb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221695#discussion_r1140503890
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/clojure/babashka.nix b/pkgs/development/interpreters/clojure/babashka.nix
> @@ -23,6 +33,13 @@ buildGraalvmNativeImage rec {
> [...]
>    '';
> 
> +  # As of v1.2.174, this will remove references to ${graalvmDrv}/conf/chronology,
> +  # not sure the implications of this but this file is not available in
> +  # graalvm19-ce anyway.
> +  postInstall = ''
> +    remove-references-to -t ${graalvmDrv} $out/bin/${executable}
> +  '';

Even the official binaries are linking to this file:

```
$ strings bb | grep conf/chronology
/home/circleci/graalvm-ce-java19-22.3.1/conf/chronology
```
