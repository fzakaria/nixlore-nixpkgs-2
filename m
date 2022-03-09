From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mokutil: init at 0.5.0
Date: Wed, 09 Mar 2022 20:13:27 +0000
Message-ID: <163434.rc823047726@nixpkgs.nixlore.dev>
In-Reply-To: <163434.patch.086e227ab990@nixpkgs.nixlore.dev>
References: <163434@nixpkgs.nixlore.dev> <163434.patch.086e227ab990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163434#discussion_r823047726
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/mokutil/default.nix b/pkgs/tools/security/mokutil/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  nativeBuildInputs = [ autoreconfHook pkg-config ];
> +  buildInputs = [ openssl efivar keyutils ];
> +
> +  meta = {
> +    homepage = "https://github.com/lcp/mokutil";
> +    description = "The utility to manipulate machines owner keys which managed in shim";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ nickcao ];

```suggestion
  meta = with lib; {
    homepage = "https://github.com/lcp/mokutil";
    description = "The utility to manipulate machines owner keys which managed in shim";
    license = licenses.gpl3Only;
    maintainers = with maintainers; [ nickcao ];
```
