From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: 1.14.1 -> 2.0.1
Date: Sun, 03 Jan 2021 04:01:45 +0000
Message-ID: <108272.rc550952493@nixpkgs.nixlore.dev>
In-Reply-To: <108272.r560667927@nixpkgs.nixlore.dev>
References: <108272@nixpkgs.nixlore.dev> <108272.r560667927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108272#discussion_r550952493
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/adblock/default.nix b/pkgs/development/python-modules/adblock/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  # There are no rust tests
> +  doCheck = false;
> +  # python tests fail with "make sure your test modules/packages have valid Python names"
> +  doInstallCheck = false;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm644 -t dist target/wheels/*.whl

Please move this into preInstallPhase.
