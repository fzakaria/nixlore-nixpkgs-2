From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flirc: init at 3.24.3
Date: Thu, 21 Oct 2021 13:36:22 +0000
Message-ID: <142433.rc733685212@nixpkgs.nixlore.dev>
In-Reply-To: <142433.patch.13396c4a9a5d@nixpkgs.nixlore.dev>
References: <142433@nixpkgs.nixlore.dev> <142433.patch.13396c4a9a5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142433#discussion_r733685212
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/flirc/default.nix b/pkgs/applications/video/flirc/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  # udev rules don't appear in the official package
> +  # https://flirc.gitbooks.io/flirc-instructions/content/linux.html
> +  installPhase = ''
> +    install -D -t $out/bin/ Flirc flirc_util
> +    install -D ${./99-flirc.rules} $out/lib/udev/rules.d/99-flirc.rules
> +  '';
> +}

meta?
