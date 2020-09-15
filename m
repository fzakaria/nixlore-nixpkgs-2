From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.bcrypt: use 3.1.x for python older than 3.6
Date: Tue, 15 Sep 2020 13:07:49 +0000
Message-ID: <97996.rc488651696@nixpkgs.nixlore.dev>
In-Reply-To: <97996.patch.4b600f9e6e58@nixpkgs.nixlore.dev>
References: <97996@nixpkgs.nixlore.dev> <97996.patch.4b600f9e6e58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97996#discussion_r488651696
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bcrypt/3_1.nix b/pkgs/development/python-modules/bcrypt/3_1.nix
> @@ -0,0 +1,23 @@
> [...]
> +  buildInputs = [ pycparser mock pytest py ];
> +  propagatedBuildInputs = [ six ] ++ optional (!isPyPy) cffi;
> +
> +  meta = {
> +    maintainers = with maintainers; [ domenkozar ];
> +    description = "Modern password hashing for your software and your servers";
> +    license = licenses.asl20;
> +    homepage = "https://github.com/pyca/bcrypt/";

These could be reordered.
```suggestion
    description = "Modern password hashing for your software and your servers";
    homepage = "https://github.com/pyca/bcrypt/";
    license = licenses.asl20;
    maintainers = with maintainers; [ domenkozar ];
```
