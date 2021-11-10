From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] OpenWebRX: init, nixos/openwebrx
Date: Wed, 10 Nov 2021 12:41:59 +0000
Message-ID: <145257.rc746549536@nixpkgs.nixlore.dev>
In-Reply-To: <145257.rc746108953@nixpkgs.nixlore.dev>
References: <145257@nixpkgs.nixlore.dev> <145257.rc746108953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145257#discussion_r746549536
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/openwebrx/default.nix b/pkgs/applications/radio/openwebrx/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +
> +    src = fetchFromGitHub {
> +      owner = "jketterl";
> +      repo = pname;
> +      rev = version;
> +      sha256 = "1j80zclg1cl5clqd00qqa16prz7cyc32bvxqz2mh540cirygq24w";
> +    };
> +

We changed over to always adding pythonImportsCheck  because it is easier for reviewers and it doesn't hurt to test that even if running tests. This gives us higher confidence when updating python package despite it being python packages.

```suggestion

    pythonImportsCheck = [ "js8py" ];

```
