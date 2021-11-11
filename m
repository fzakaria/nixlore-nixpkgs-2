From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] copier: init at 7.0.1
Date: Thu, 11 Nov 2021 19:03:56 +0000
Message-ID: <145528.rc747748184@nixpkgs.nixlore.dev>
In-Reply-To: <145528.patch.d990057380fa@nixpkgs.nixlore.dev>
References: <145528@nixpkgs.nixlore.dev> <145528.patch.d990057380fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145528#discussion_r747748184
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/copier/default.nix b/pkgs/tools/misc/copier/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  postFixup = ''
> +    substituteInPlace $out/${python3.sitePackages}/copier/__init__.py \
> +      --replace "0.0.0" "5.1.0+git${src.rev}"
> +  '';
> +
> +  meta = with lib; {
> +    description = "Library and command-line utility for rendering projects templates.";
> +    homepage = "github.com/copier-org/copier";

Opinionated change

```suggestion
    homepage = "https://copier.readthedocs.io";
```
