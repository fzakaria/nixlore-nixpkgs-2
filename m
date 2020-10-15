From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.cpupower-gui: init at 1.0.0
Date: Thu, 15 Oct 2020 22:40:33 +0000
Message-ID: <100120.rc505904095@nixpkgs.nixlore.dev>
In-Reply-To: <100120.rc505864205@nixpkgs.nixlore.dev>
References: <100120@nixpkgs.nixlore.dev> <100120.rc505864205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100120#discussion_r505904095
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cpupower/gui.nix b/pkgs/os-specific/linux/cpupower/gui.nix
> @@ -0,0 +1,86 @@
> [...]
> +  '';
> +
> +  strictDeps = false;
> +  dontWrapGApps = true;
> +
> +  preFixup = ''
> +    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
> +  '';

`"''${gappsWrapperArgs[@]}"` gives me a syntax error on `@`. `"\${gappsWrapperArgs[@]}"` works.
