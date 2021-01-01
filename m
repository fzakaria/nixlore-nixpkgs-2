From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeplane: init at 1.8.11
Date: Fri, 01 Jan 2021 02:53:19 +0000
Message-ID: <108092.rc550722432@nixpkgs.nixlore.dev>
In-Reply-To: <108092.patch.c1f3e25adae2@nixpkgs.nixlore.dev>
References: <108092@nixpkgs.nixlore.dev> <108092.patch.c1f3e25adae2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108092#discussion_r550722432
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/freeplane/default.nix b/pkgs/applications/misc/freeplane/default.nix
> @@ -0,0 +1,137 @@
> [...]
> +  inherit pname version src patches;
> +  name = "${pname}-${version}";
> +
> +  nativeBuildInputs = [ jdk11 gradle_5 ];
> +
> +  buildPhase = ''
> +    export GRADLE_USER_HOME=$(mktemp -d)
> +    mkdir -p -- ./freeplane/build/emoji/txt ./freeplane/build/emoji/resources/images

```suggestion
    mkdir -p freeplane/build/emoji/{txt,resources/images}
```
