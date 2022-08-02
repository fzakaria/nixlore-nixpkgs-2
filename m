From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gostatic: init at 2.35
Date: Tue, 02 Aug 2022 03:13:29 +0000
Message-ID: <182549.rc935075517@nixpkgs.nixlore.dev>
In-Reply-To: <182549.patch.66717e13a11d@nixpkgs.nixlore.dev>
References: <182549@nixpkgs.nixlore.dev> <182549.patch.66717e13a11d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182549#discussion_r935075517
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gostatic/default.nix b/pkgs/applications/misc/gostatic/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  ldflags = [ "-s" "-w" ];
> +
> +  passthru = {
> +    updateScript = nix-update-script { attrPath = pname; };
> +    tests.version = testers.testVersion {
> +      package = gostatic;
> +      command = "gostatic -V";
> +      version = version;

This line can be removed.
