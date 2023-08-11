From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pipx: remove from python3Packages
Date: Fri, 11 Aug 2023 03:29:34 +0000
Message-ID: <246699.rc1290860161@nixpkgs.nixlore.dev>
In-Reply-To: <246699.patch.71a100d50a5c@nixpkgs.nixlore.dev>
References: <246699@nixpkgs.nixlore.dev> <246699.patch.71a100d50a5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246699#discussion_r1290860161
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/pipx/default.nix b/pkgs/tools/package-management/pipx/default.nix
> @@ -1,45 +1,42 @@
> [...]
>      owner = "pipxproject";
>      repo = pname;
>      rev = "refs/tags/${version}";
>      hash = "sha256-lm/Q+8nNubhaUR1pUbSIoD4DEUEkK+pQvvUdWNquW4Q=";
>    };
>  
> -  nativeBuildInputs = [
> +  nativeBuildInputs = with python3.pkgs; [

```suggestion
  nativeBuildInputs = with python3.pythonForBuild.pkgs; [
```

without this `pkgsCross.aarch64-multiplatform.pipx` freezes at

```
pipx> Successfully installed pipx-1.2.0
pipx> /build/source
```
and starts hogging memory (many bash -e ...default-builder.sh start running)
