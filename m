From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] innernet: init at 1.0.0
Date: Tue, 30 Mar 2021 15:46:04 +0000
Message-ID: <118007.rc604219124@nixpkgs.nixlore.dev>
In-Reply-To: <118007.patch.be13d6aa35c6@nixpkgs.nixlore.dev>
References: <118007@nixpkgs.nixlore.dev> <118007.patch.be13d6aa35c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118007#discussion_r604219124
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/innernet/default.nix b/pkgs/tools/networking/innernet/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  LIBCLANG_PATH = "${llvmPackages.libclang}/lib";
> +
> +  nativeBuildInputs = with llvmPackages; [ llvm clang linuxHeaders ];
> +  buildInputs = [ sqlite ];
> +  cargoSha256 = "sha256-9Uv1F/o8gKhigmCp2xjdSCTLpvK66fKfkBQfWzY+KPk=";
> +
> +  meta = with lib; {
> +    description = "A private network system that uses WireGuard under the hood.";

```suggestion
    description = "A private network system that uses WireGuard under the hood";
```

>  description
>
>    A short (one-line) description of the package. This is shown by nix-env -q --description and also on the Nixpkgs release pages.
>
>    **Don’t include a period at the end.** Don’t include newline characters. Capitalise the first character. For brevity, don’t repeat the name of package — just describe what it does. 

https://nixos.org/manual/nixpkgs/stable/#sec-standard-meta-attributes
