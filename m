From: "akinomyoga" <akinomyoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] blesh: init at 2022-07-24
Date: Mon, 18 Jul 2022 18:51:30 +0000
Message-ID: <181963.rc923710664@nixpkgs.nixlore.dev>
In-Reply-To: <181963.patch.f117985a0fa9@nixpkgs.nixlore.dev>
References: <181963@nixpkgs.nixlore.dev> <181963.patch.f117985a0fa9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181963#discussion_r923710664
X-GitHub-Login: akinomyoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/ble.sh/default.nix b/pkgs/shells/bash/ble.sh/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    hash = "sha256-Gfo2S1t5Kdy+8TEDS4M5yhyRShvzQIljdE0MQK1CL+4=";
> +    fetchSubmodules = true;
> +  };
> +
> +  doCheck = true;
> +
> +  postInstall = ''
> +    mkdir -p "$out/bin"

I'm not familiar with NixOS, but I'm wondering if this is really the standard way to make the path to the source script available to users. I don't find other Bash configuration putting their source script, which are supposed to be directly sourced from the users' configuration, in `bin` (or in other words, `PATH`). For example,

- [bash-preexec](https://github.com/NixOS/nixpkgs/blob/1161e52b7c36fb908fd1eb26f141278b544cddb5/pkgs/development/libraries/bash/bash-preexec/default.nix)
- [bash-completion](https://github.com/NixOS/nixpkgs/blob/master/pkgs/shells/bash/bash-completion/default.nix)
- [gitstatus](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/version-management/git-and-tools/gitstatus/default.nix)

Is there any existing case of putting the script to source in `bin`? Isn't it possible to use one of the approaches answered in the following Stack Overflow question?

- [How can I reference the store path of a Nix package? - Unix &amp; Linux Stack Exchange](https://unix.stackexchange.com/questions/541551/how-can-i-reference-the-store-path-of-a-nix-package)
