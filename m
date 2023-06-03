From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.camply: init at 0.22.1
Date: Sat, 03 Jun 2023 10:30:37 +0000
Message-ID: <184315.rc1215407430@nixpkgs.nixlore.dev>
In-Reply-To: <184315.patch.93eb7afba7eb@nixpkgs.nixlore.dev>
References: <184315@nixpkgs.nixlore.dev> <184315.patch.93eb7afba7eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184315#discussion_r1215407430
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/camply/default.nix b/pkgs/development/python-modules/camply/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-9FW4qdsrpXw9JbZCVB1CyOgvFViFlEBn8sEXiKKuzw4=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace 'requests~=2.28.2' 'requests~=2.31.0'

```suggestion
      --replace 'requests~=2.28.2' 'requests'
```

Let's not remove the pin to add our own.
