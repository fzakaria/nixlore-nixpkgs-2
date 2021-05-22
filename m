From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init: octave_kernel at 0.32.0, metakernel at 0.27.5
Date: Sat, 22 May 2021 06:11:38 +0000
Message-ID: <123948.rc637361376@nixpkgs.nixlore.dev>
In-Reply-To: <123948.patch.d026185c79ee@nixpkgs.nixlore.dev>
References: <123948@nixpkgs.nixlore.dev> <123948.patch.d026185c79ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123948#discussion_r637361376
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/metakernel/default.nix b/pkgs/development/python-modules/metakernel/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0aqq9zil6h7kxsg3v2008nr6lv47qvcsash8qzmi1xh6r4x606zy";
> +  };
> +
> +  buildInputs = [ipykernel] ++ lib.optional isPy27 [mock pytest];
> +  propagatedBuildInputs = [ipykernel];

python packages should go in propagatedBuildInputs. Test inputs go into checkInputs.

Dont have to worry about python2 anymore, has been moved
```suggestion
  propagatedBuildInputs = [ ipykernel ];

   checkInputs = [ mock pytest ];
```
