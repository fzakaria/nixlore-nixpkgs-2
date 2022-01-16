From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] tsm-client: 8.1.8.0 -> 8.1.13.3 (log4j security update), other package and module fixes/improvements
Date: Sun, 16 Jan 2022 22:51:02 +0000
Message-ID: <138386.rc785530083@nixpkgs.nixlore.dev>
In-Reply-To: <138386.patch.f6dca95c5dc8@nixpkgs.nixlore.dev>
References: <138386@nixpkgs.nixlore.dev> <138386.patch.f6dca95c5dc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138386#discussion_r785530083
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/tsm-client/test-cli.nix b/pkgs/tools/backup/tsm-client/test-cli.nix
> @@ -0,0 +1,58 @@
> [...]
> +  grep ARBITRARYNODENAME dsmc-stdout
> +
> +  # does it try (and fail) to connect to the server?
> +  # if it does, it reports the "TCP/IP connection failure" error code
> +  grep ANS1017E dsmc-stdout
> +  grep ANS1017E $DSM_LOG/dsmerror.log
> +
> +  touch ${placeholder "out"}

```suggestion
  touch $out
```
or this. Doesn't really matter.
