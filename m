From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] craftos-pc: 2.6.6 -> 2.7.3
Date: Tue, 24 Jan 2023 19:03:30 +0000
Message-ID: <208549.rc1085779453@nixpkgs.nixlore.dev>
In-Reply-To: <208549.patch.fb8cf494a107@nixpkgs.nixlore.dev>
References: <208549@nixpkgs.nixlore.dev> <208549.patch.fb8cf494a107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208549#discussion_r1085779453
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/craftos-pc/default.nix b/pkgs/applications/emulators/craftos-pc/default.nix
> @@ -14,29 +14,30 @@
> [...]
> +    sha256 = "sha256-UaachE3lonHrNaOPrM3oAIQ8Kq0NuryytS6/sypF6fw=";
>    };
>  in
>  
>  stdenv.mkDerivation rec {
>    pname = "craftos-pc";
> -  version = "2.6.6";
> +  version = version;

```suggestion
  inherit version;
```

Otherwise you get an infinite recursion due to the `rec`.
