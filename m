From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mucommander: 0.9.3-3 -> 1.1.0-1
Date: Tue, 08 Nov 2022 01:15:30 +0000
Message-ID: <200050.rc1016049777@nixpkgs.nixlore.dev>
In-Reply-To: <200050.patch.1df9c7e0ec20@nixpkgs.nixlore.dev>
References: <200050@nixpkgs.nixlore.dev> <200050.patch.1df9c7e0ec20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200050#discussion_r1016049777
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/file-managers/mucommander/default.nix b/pkgs/applications/file-managers/mucommander/default.nix
> @@ -1,86 +1,108 @@
> [...]
> -    find . -type f -name build.gradle \
> -      -exec perl -i.bak3 -pe "s#(repositories\.jcenter\(\))#
> -                                \1
> -                                compileJava.options.encoding = 'UTF-8'
> -                                compileTestJava.options.encoding = 'UTF-8'
> -                               #" {} \;
> +      --replace "git = grgit.open(dir: project.rootDir)"  "" \
> +      --replace "revision = git.head().id" "revision = 'abcdefgh'"

```suggestion
      --replace "revision = git.head().id" "revision = '${version}'"
```
lets do this instead
