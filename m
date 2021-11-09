From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timeshift: init at 22.06.1
Date: Tue, 09 Nov 2021 14:09:25 +0000
Message-ID: <126481.rc745650665@nixpkgs.nixlore.dev>
In-Reply-To: <126481.patch.c7cb6f953936@nixpkgs.nixlore.dev>
References: <126481@nixpkgs.nixlore.dev> <126481.patch.c7cb6f953936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126481#discussion_r745650665
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/backup/timeshift/unwrapped.nix b/pkgs/applications/backup/timeshift/unwrapped.nix
> @@ -0,0 +1,100 @@
> [...]
> +
> +  postFixup = ''
> +    substituteInPlace "$out/bin/timeshift-launcher" \
> +        --replace "app_command='timeshift-gtk'" 'app_command='"'"'''"'"'"$(realpath "$(dirname "$0")")"'"'"'/timeshift-gtk'"'"'''
> +
> +    substituteInPlace "$out/bin/timeshift-launcher" \
> +        --replace 'pkexec ''${app_command}' 'pkexec env DISPLAY=$DISPLAY XAUTHORITY=$XAUTHORITY "''${app_command}"'
> +  '';

Can we replace this with a patch?
