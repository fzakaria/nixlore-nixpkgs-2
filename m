From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kavita: init
Date: Mon, 01 May 2023 21:42:29 +0000
Message-ID: <228002.rc1181915539@nixpkgs.nixlore.dev>
In-Reply-To: <228002.patch.71eb54d28659@nixpkgs.nixlore.dev>
References: <228002@nixpkgs.nixlore.dev> <228002.patch.71eb54d28659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228002#discussion_r1181915539
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kavita.nix b/nixos/tests/kavita.nix
> @@ -0,0 +1,37 @@
> [...]
> +    });
> +    manifestUrl = "http://kavita:5000/site.webmanifest";
> +  in ''
> +    kavita.start
> +    kavita.wait_for_unit("kavita.service")
> +
> +    # Check that static assets are working
> +    kavita.wait_until_succeeds("curl ${manifestUrl} | grep Kavita")

```suggestion
  in ''
    kavita.start
    kavita.wait_for_unit("kavita.service")

    # Check that static assets are working
    kavita.wait_until_succeeds("curl "http://kavita:5000/site.webmanifest" | grep Kavita")
```
