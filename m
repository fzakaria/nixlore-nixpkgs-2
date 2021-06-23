From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] joystickwake: init at 0.2.4
Date: Wed, 23 Jun 2021 11:41:54 +0000
Message-ID: <127879.rc657012887@nixpkgs.nixlore.dev>
In-Reply-To: <127879.patch.aecc760c0515@nixpkgs.nixlore.dev>
References: <127879@nixpkgs.nixlore.dev> <127879.patch.aecc760c0515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127879#discussion_r657012887
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/joystickwake/default.nix b/pkgs/tools/games/joystickwake/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    sha256 = "0j8xwfmzzmc9s88zvzc3lv67821r6x28vy6vli3srvx859wprppd";
> +  };
> +
> +  buildInputs = with python3.pkgs;
> +    ([ pyudev ] ++ (lib.optional withX11 xlib));
> +
> +  propagatedBuildInputs = with python3.pkgs;
> +    ([ pyudev ] ++ (lib.optional withX11 xlib));

```suggestion
  propagatedBuildInputs = with python3.pkgs; [ pyudev xlib ];
```
