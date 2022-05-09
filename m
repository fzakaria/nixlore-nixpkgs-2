From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] salt: 3004.1 - bugfixes
Date: Mon, 09 May 2022 11:36:00 +0000
Message-ID: <172129.rc867915845@nixpkgs.nixlore.dev>
In-Reply-To: <172129.patch.93493a599e00@nixpkgs.nixlore.dev>
References: <172129@nixpkgs.nixlore.dev> <172129.patch.93493a599e00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172129#discussion_r867915845
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/salt/default.nix b/pkgs/tools/admin/salt/default.nix
> @@ -39,18 +25,46 @@ py.pkgs.buildPythonApplication rec {
> [...]
> +
> +    # 3004.1: requirement of pyzmq was restricted to <22.0.0; looks like that req was incorrect
> +    # https://github.com/saltstack/salt/commit/070597e525bb7d56ffadede1aede325dfb1b73a4
> +    # https://bugs.freebsd.org/bugzilla/show_bug.cgi?id=259279
> +    # https://github.com/saltstack/salt/pull/61163
> +    substituteInPlace requirements/zeromq.txt \
> +      --replace 'pyzmq>=17.0.0,<22.0.0 ; python_version < "3.9"' 'pyzmq>=17.0.0 ; python_version < "3.9"'
> +    substituteInPlace requirements/zeromq.txt \

```suggestion
      --replace 'pyzmq>=17.0.0,<22.0.0 ; python_version < "3.9"' 'pyzmq>=17.0.0 ; python_version < "3.9"' \
```
