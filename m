From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pwntools + unicorn update
Date: Sun, 26 Jul 2020 16:48:49 +0000
Message-ID: <93927.rc460548896@nixpkgs.nixlore.dev>
In-Reply-To: <93927.patch.edfcd37def19@nixpkgs.nixlore.dev>
References: <93927@nixpkgs.nixlore.dev> <93927.patch.edfcd37def19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93927#discussion_r460548896
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pwntools/default.nix b/pkgs/development/python-modules/pwntools/default.nix
> @@ -5,15 +5,25 @@
> [...]
> +  # Upstream has set an upper bound on unicorn because of https://github.com/Gallopsled/pwntools/issues/1538,
> +  # but since that is a niche use case and it requires extra work to get unicorn 1.0.2rc3 to work we relax
> +  # the bound here. Check if this is still necessary when updating!
> +  postPatch = ''
> +    sed -i 's/unicorn>=1.0.2rc1,<1.0.2rc4/unicorn>=1.0.2rc1/' setup.py
> +  '';
> +
> +  propagatedBuildInputs = [

if changing formatting, consider a single line per package
