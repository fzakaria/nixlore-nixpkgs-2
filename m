From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taskspooler: init at 1.0
Date: Wed, 23 Jun 2021 12:07:38 +0000
Message-ID: <127881.rc657029968@nixpkgs.nixlore.dev>
In-Reply-To: <127881.rc657011255@nixpkgs.nixlore.dev>
References: <127881@nixpkgs.nixlore.dev> <127881.rc657011255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127881#discussion_r657029968
X-GitHub-Login: sheepforce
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

Just looked it up. It's gpl2Plus. Changed it.
