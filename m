From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] passwdqc: init at 2.0.3
Date: Thu, 02 Nov 2023 21:50:11 +0000
Message-ID: <260903.rc1380818655@nixpkgs.nixlore.dev>
In-Reply-To: <260903.patch.7d002329524f@nixpkgs.nixlore.dev>
References: <260903@nixpkgs.nixlore.dev> <260903.patch.7d002329524f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260903#discussion_r1380818655
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/passwdqc/package.nix b/pkgs/by-name/pa/passwdqc/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    "CONFDIR=${placeholder "out"}/etc"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Password/passphrase strength checking and enforcement";
> +    homepage = "https://www.openwall.com/passwdqc/";
> +    platforms = platforms.linux;
> +    license = licenses.bsd0;

This doesn't seem entirely correct

https://www.openwall.com/passwdqc/LICENSE

Parts of the code seems to be `bsd3` (and gpl2, but that's not included in the tarball?)

```suggestion
    license = with licenses; [ bsd0 bsd3 ];
```
