From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwarfs: init at 0.6.1
Date: Tue, 19 Jul 2022 02:05:31 +0000
Message-ID: <181723.rc923995369@nixpkgs.nixlore.dev>
In-Reply-To: <181723.patch.73570ddb89ad@nixpkgs.nixlore.dev>
References: <181723@nixpkgs.nixlore.dev> <181723.patch.73570ddb89ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181723#discussion_r923995369
X-GitHub-Login: tpwrules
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

IMO this additional `from Nixpkgs :)` text is not appropriate. Please remove it.

The official builds also prefix this with a `v`.
