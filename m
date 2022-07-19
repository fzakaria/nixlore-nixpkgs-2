From: "keksbg" <keksbg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwarfs: init at 0.6.1
Date: Tue, 19 Jul 2022 08:11:09 +0000
Message-ID: <181723.rc924194462@nixpkgs.nixlore.dev>
In-Reply-To: <181723.rc923995369@nixpkgs.nixlore.dev>
References: <181723@nixpkgs.nixlore.dev> <181723.rc923995369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181723#discussion_r924194462
X-GitHub-Login: keksbg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/dwarfs/default.nix b/pkgs/tools/filesystems/dwarfs/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +
> +  # ...but the files are still kinda ugly, so let's make the data prettier for wherever it gets used ;)
> +  postConfigure = ''
> +    sed -i \
> +      -e 's/\(PRJ_GIT_REV = \).*/\1"${src.rev}";/' \
> +      -e 's/\(PRJ_GIT_DESC = \).*/\1"${version}";/' \
> +      -e 's/\(PRJ_GIT_BRANCH = \).*/\1"${src.rev}";/' \
> +      -e 's/\(PRJ_GIT_ID = \).*/\1"${version} from Nixpkgs :)";/' \

Will be fixed in the next commit(s)
