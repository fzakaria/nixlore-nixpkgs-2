From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] litex: init at 2023.04
Date: Mon, 12 Feb 2024 20:34:06 +0000
Message-ID: <237658.rc1486741655@nixpkgs.nixlore.dev>
In-Reply-To: <237658.patch.233507f3c437@nixpkgs.nixlore.dev>
References: <237658@nixpkgs.nixlore.dev> <237658.patch.233507f3c437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237658#discussion_r1486741655
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6237,6 +6237,16 @@ self: super: with self; {
> [...]
> +
> +  litex-boards = callPackage ../development/python-modules/litex-boards { };
> +
> +  litespi = callPackage ../development/python-modules/litespi { };
> +
> +  pythondata-cpu-vexriscv = callPackage ../development/python-modules/pythondata-cpu-vexriscv { };
> +  pythondata-software-picolibc = callPackage ../development/python-modules/pythondata-software-picolibc { };
> +  pythondata-software-compiler_rt = callPackage ../development/python-modules/pythondata-software-compiler_rt { };

```suggestion
  pythondata-cpu-vexriscv = callPackage ../development/python-modules/pythondata-cpu-vexriscv { };

  pythondata-software-picolibc = callPackage ../development/python-modules/pythondata-software-picolibc { };

  pythondata-software-compiler-rt = callPackage ../development/python-modules/pythondata-software-compiler-rt { };
```

Per python ecosystem docs we always normalise attrs and pnames and replace special characters like underscore with a dash and make it all lower cased.
