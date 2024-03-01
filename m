From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quiet: init at 2.3.2
Date: Fri, 01 Mar 2024 15:22:25 +0000
Message-ID: <254839.rc1509152334@nixpkgs.nixlore.dev>
In-Reply-To: <254839.rc1503266960@nixpkgs.nixlore.dev>
References: <254839@nixpkgs.nixlore.dev> <254839.rc1503266960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254839#discussion_r1509152334
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quiet/package.nix b/pkgs/by-name/qu/quiet/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    hash = "sha256-2rrm8ejuDR1yjj5qpmKLYMniuirTQEtMTd0pUGkgEhU=";
> +  };
> +
> +  extraInstallCommands = ''
> +    mv $out/bin/quiet-${version} $out/bin/${pname}
> +  '';
> +
> +  meta = with lib; {

Why ask for this change?

`lib` is used three times in `meta`, I don’t see a reason to not use `with lib` here.
