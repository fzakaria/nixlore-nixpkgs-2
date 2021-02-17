From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] swtpm: init at 0.5.2
Date: Wed, 17 Feb 2021 07:29:33 +0000
Message-ID: <113362.rc577380305@nixpkgs.nixlore.dev>
In-Reply-To: <113362.patch.7777e229a1ca@nixpkgs.nixlore.dev>
References: <113362@nixpkgs.nixlore.dev> <113362.patch.7777e229a1ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113362#discussion_r577380305
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/libtpms/default.nix b/pkgs/tools/security/libtpms/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    "--with-tpm2" # TPM2 support is flagged experimental by upstream
> +  ];
> +
> +  meta = {
> +    description = "The libtpms library provides software emulation of a Trusted Platform Module (TPM 1.2 and TPM 2.0)";
> +    homepage = https://github.com/stefanberger/libtpms;
> +    license = stdenv.lib.licenses.bsd3;
> +    maintainers = [ stdenv.lib.maintainers.baloo ];

```suggestion
  meta = with lib; {
    description = "The libtpms library provides software emulation of a Trusted Platform Module (TPM 1.2 and TPM 2.0)";
    homepage = "https://github.com/stefanberger/libtpms";
    license = licenses.bsd3;
    maintainers = [ maintainers.baloo ];
```

see https://github.com/NixOS/nixpkgs/issues/108938
