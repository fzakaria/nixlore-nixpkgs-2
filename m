From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kpack: init at 1.1.0
Date: Sat, 22 Aug 2020 01:33:32 +0000
Message-ID: <95846.rc475029983@nixpkgs.nixlore.dev>
In-Reply-To: <95846.patch.8f9edc3aee66@nixpkgs.nixlore.dev>
References: <95846@nixpkgs.nixlore.dev> <95846.patch.8f9edc3aee66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95846#discussion_r475029983
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/kpack/default.nix b/pkgs/development/tools/misc/kpack/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  buildInputs = [ asciidoc libxslt.bin docbook_xsl ];
> +
> +  hardeningDisable = [ "fortify" ];
> +
> +  meta = with stdenv.lib; {
> +    homepage    = "https://knightos.org/";
> +    description = "A tool to create or extract KnightOS packages";
> +    license     = licenses.lgpl2;

```suggestion
    license     = licenses.lgpl2Only;
```
Since the source code does not contain comments allowing later versions, this needs to be only lgpl2.
