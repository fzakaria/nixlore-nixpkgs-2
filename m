From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3.pkgs.scipy: 1.10.1 -> 1.11.1 & more
Date: Wed, 12 Jul 2023 12:51:59 +0000
Message-ID: <239969.rc1261134627@nixpkgs.nixlore.dev>
In-Reply-To: <239969.rc1244919121@nixpkgs.nixlore.dev>
References: <239969@nixpkgs.nixlore.dev> <239969.rc1244919121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239969#discussion_r1261134627
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -17,46 +22,140 @@
> [...]
> +    echo "Running meson setup"
> +    mkdir -p build
> +    meson setup \
> +      --cross-file=${crossFile} \
> +      -Dblas=${blasName} \
> +      -Dlapack=${lapackName} \
> +      build
> +  '';

@SomeoneSerge did you manage to get pypaBuildHook working in #230131 ? I tried to pick up your work from there and I get:
```
python3.10-scipy> Executing pypaBuildPhase
python3.10-scipy> Creating a wheel...
python3.10-scipy> * Getting build dependencies for sdist...
python3.10-scipy> ERROR Missing dependencies:
python3.10-scipy>       pythran<0.14.0,>=0.12.0
python3.10-scipy>       numpy==1.21.6; python_version == "3.10" and (platform_system != "Windows" and platform_machine != "loongarch64") and platform_python_implementation != "PyPy"
```
