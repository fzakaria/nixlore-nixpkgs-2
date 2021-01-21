From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] remctl: init at 3.17
Date: Thu, 21 Jan 2021 13:37:54 +0000
Message-ID: <110336.rc561885713@nixpkgs.nixlore.dev>
In-Reply-To: <110336.r573332551@nixpkgs.nixlore.dev>
References: <110336@nixpkgs.nixlore.dev> <110336.r573332551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110336#discussion_r561885713
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/remctl/default.nix b/pkgs/tools/networking/remctl/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  postPatch = ''
> +    # Fix references to /usr/bin/perl in tests.
> +    patchShebangs tests
> +    # Disable acl/localgroup test that does not work in sandbox.
> +    sed -i '/server\/acl\/localgroup/d' tests/TESTS
> +  '';
> +
> +  nativeBuildInputs = [ autoreconfHook perl pkgconfig ];

```suggestion
  nativeBuildInputs = [ autoreconfHook perl pkg-config ];
```
pkgconfig is deprecated and ofborg should error about this.
