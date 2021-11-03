From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosign: 1.2.1 -> 1.3.0
Date: Wed, 03 Nov 2021 10:04:53 +0000
Message-ID: <144369.rc741775380@nixpkgs.nixlore.dev>
In-Reply-To: <144369.patch.6ba92e5f306b@nixpkgs.nixlore.dev>
References: <144369@nixpkgs.nixlore.dev> <144369.patch.6ba92e5f306b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144369#discussion_r741775380
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cosign/default.nix b/pkgs/tools/security/cosign/default.nix
> @@ -1,29 +1,36 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "sha256-peR/TPydR4O6kGkRUpOgUCJ7xGRLbl9pYB1lAehjVK4=";
> +    sha256 = "sha256-VKlM+bsK2Oj0UB4LF10pHEIJqXv6cAO5rtxnTogpfOk=";
>    };
>  
>    buildInputs =
>      lib.optional (stdenv.isLinux && pivKeySupport) (lib.getDev pcsclite)
>      ++ lib.optionals (stdenv.isDarwin && pivKeySupport) [ PCSC ];

```suggestion
  buildInputs = lib.optional (stdenv.isLinux && pivKeySupport) (lib.getDev pcsclite)
    ++ lib.optional (stdenv.isDarwin && pivKeySupport) PCSC;
```
