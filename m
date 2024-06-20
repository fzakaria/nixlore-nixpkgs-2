From: "jfvillablanca" <jfvillablanca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtcqs: init at 0.6.2
Date: Thu, 20 Jun 2024 04:53:28 +0000
Message-ID: <260371.rc1646939003@nixpkgs.nixlore.dev>
In-Reply-To: <260371.rc1644654362@nixpkgs.nixlore.dev>
References: <260371@nixpkgs.nixlore.dev> <260371.rc1644654362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260371#discussion_r1646939003
X-GitHub-Login: jfvillablanca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtcqs/package.nix b/pkgs/by-name/rt/rtcqs/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-DfeV9kGhdMf6hZ1iNJ0L3HUn7m8c1gRK5cjtJNUAvJI=";
> +  };
> +
> +  nativeBuildInputs = with python3.pkgs; [ setuptools ];
> +  propagatedBuildInputs = [ tk ] ++ (with python3.pkgs; [ pysimplegui ]);

is it okay to use overlays/overrides in nixpkgs? **pysimplegui** is marked as broken and version 5 is now unfree???
checking upstream pyproject.toml of **rtcqs**, it only needs:

```
dependencies = [
    "PySimpleGUI == 4.60.5",
]
```
