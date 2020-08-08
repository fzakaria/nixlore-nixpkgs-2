From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino-cli: init at 0.11.0
Date: Sat, 08 Aug 2020 13:11:04 +0000
Message-ID: <94899.rc467463694@nixpkgs.nixlore.dev>
In-Reply-To: <94899.patch.8315778d5d7e@nixpkgs.nixlore.dev>
References: <94899@nixpkgs.nixlore.dev> <94899.patch.8315778d5d7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94899#discussion_r467463694
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/arduino/arduino-cli/default.nix b/pkgs/development/arduino/arduino-cli/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  };
> +
> +# buildFHSUserEnv is needed because the arduino-cli downloads compiler
> +# toolchains from the internet that have their interpreters pointed at
> +# /lib64/ld-linux-x86-64.so.2
> +in buildFHSUserEnv {
> +  name = pkg.name;

```suggestion
  inherit (pkg) name meta;
```
