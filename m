From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taskspooler: init at 1.0
Date: Wed, 23 Jun 2021 11:39:25 +0000
Message-ID: <127881.rc657011255@nixpkgs.nixlore.dev>
In-Reply-To: <127881.patch.ca8b252d19cc@nixpkgs.nixlore.dev>
References: <127881@nixpkgs.nixlore.dev> <127881.patch.ca8b252d19cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127881#discussion_r657011255
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/taskspooler/default.nix b/pkgs/tools/system/taskspooler/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  postFixup = ''
> +    wrapProgram $out/bin/ts \
> +      --set-default TS_SLOTS "$(${coreutils}/bin/nproc --all)"
> +  '';
> +
> +  meta = with lib; {
> +    description = "Simple single node task scheduler";
> +    license = licenses.gpl2;

Do you know if the license is gpl2Only or gpl2Plus?
