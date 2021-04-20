From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosign: 0.2.0 -> 0.3.0
Date: Tue, 20 Apr 2021 16:34:52 +0000
Message-ID: <119928.rc616854278@nixpkgs.nixlore.dev>
In-Reply-To: <119928.patch.647960c60bfc@nixpkgs.nixlore.dev>
References: <119928@nixpkgs.nixlore.dev> <119928.patch.647960c60bfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119928#discussion_r616854278
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cosign/default.nix b/pkgs/tools/security/cosign/default.nix
> @@ -1,17 +1,23 @@
> [...]
> -    sha256 = "1zwb2q62ngb2zh1hasvq7r7pmrjlpgfhs5raibbhkxbk5kayvmii";
> +    sha256 = "0hisjyn5z93w34gxvz1z0l74gmj8js5l3lbqhqz7pc0fra59lvx6";
>    };
>  
> -  vendorSha256 = "0nwbjaps4z5fhiknbj9pybxb6kgwb1vf2qhy0mzpycprf04q6g0v";
> +  buildInputs =
> +    lib.optional stdenv.isLinux (lib.getDev pcsclite)
> +    ++ lib.optional stdenv.isDarwin (darwin.apple_sdk.frameworks.PCSC);

```suggestion
  buildInputs = lib.optionals stdenv.isLinux [ (lib.getDev pcsclite) ]
    ++ lib.optionals stdenv.isDarwin [ PCSC ];
```
