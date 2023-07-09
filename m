From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.requests-mock: 1.10.0 -> 1.11.0
Date: Sun, 09 Jul 2023 14:56:46 +0000
Message-ID: <241075.rc1257497156@nixpkgs.nixlore.dev>
In-Reply-To: <241075.patch.67d8fed633fb@nixpkgs.nixlore.dev>
References: <241075@nixpkgs.nixlore.dev> <241075.patch.67d8fed633fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241075#discussion_r1257497156
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requests-mock/default.nix b/pkgs/development/python-modules/requests-mock/default.nix
> @@ -1,33 +1,52 @@
> [...]
> +    # Test Testtools
> +    ${python.interpreter} -m testtools.run discover
> +
> +    # Test PyTest
> +    pytest tests/pytest
> +
> +    runHook postCheck
> +  '';

Can we just use pytestCheckHook?
