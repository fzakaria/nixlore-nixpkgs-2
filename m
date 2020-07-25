From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_p11: add
Date: Sat, 25 Jul 2020 06:59:15 +0000
Message-ID: <89206.rc460374694@nixpkgs.nixlore.dev>
In-Reply-To: <89206.patch.d2460f7028ce@nixpkgs.nixlore.dev>
References: <89206@nixpkgs.nixlore.dev> <89206.patch.d2460f7028ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89206#discussion_r460374694
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/pam_p11/default.nix b/pkgs/os-specific/linux/pam_p11/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  nativeBuildInputs = [ autoreconfHook pkg-config ];
> +  buildInputs = [ pam openssl libp11 ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/OpenSC/pam_p11";
> +    description = "Authentication with PKCS#11 modules";
> +    license = licenses.lgpl21;

```suggestion
    license = licenses.lgpl21Plus;
```

see https://github.com/OpenSC/pam_p11/blob/307fa14e75b353fa624761afed93063b4a872b8e/src/login.c#L4-L7

Looks good otherwise.
