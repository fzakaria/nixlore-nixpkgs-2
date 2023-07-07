From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.metawear: init at 1.0.8
Date: Fri, 07 Jul 2023 20:33:24 +0000
Message-ID: <238630.rc1256439187@nixpkgs.nixlore.dev>
In-Reply-To: <238630.patch.532b6a241764@nixpkgs.nixlore.dev>
References: <238630@nixpkgs.nixlore.dev> <238630.patch.532b6a241764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238630#discussion_r1256439187
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/metawear/default.nix b/pkgs/development/python-modules/metawear/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  pythonImportsCheck = [ "mbientlab" "mbientlab.metawear" ];
> +
> +  meta = with lib; {
> +    description = "Python bindings for the MetaWear C++ SDK by MbientLab";
> +    homepage = "https://github.com/mbientlab/metawear-sdk-python";
> +    license = with licenses; [ unfree ];
> +    maintainers = with maintainers; [ stepbrobd ];
> +    platforms = [ "aarch64-linux" "x86_64-linux" ];

```suggestion
    platforms = stdenv.isLinux;
```
