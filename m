From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] backblaze: 2.0.2 -> 2.1.0
Date: Mon, 30 Nov 2020 01:11:00 +0000
Message-ID: <105390.rc532300453@nixpkgs.nixlore.dev>
In-Reply-To: <105390.patch.daf4944dd5cb@nixpkgs.nixlore.dev>
References: <105390@nixpkgs.nixlore.dev> <105390.patch.daf4944dd5cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105390#discussion_r532300453
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/backblaze-b2/default.nix b/pkgs/development/tools/backblaze-b2/default.nix
> @@ -1,34 +1,28 @@
> [...]
> -  ];
> -
> -  # doCheck = false;
> -  checkPhase = ''
> -    nosetests
> -  '';
> +  # Nosetests/pytest are failing on release 2.1.0
> +  doCheck = false;

```suggestion
  disabledTests = [
    "test_files_headers"
    "test_integration"
  ];
```
