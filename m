From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: Introduce ldflags argument
Date: Thu, 03 Jun 2021 16:09:18 +0000
Message-ID: <125520.rc644930795@nixpkgs.nixlore.dev>
In-Reply-To: <125520.patch.764d1c0382c2@nixpkgs.nixlore.dev>
References: <125520@nixpkgs.nixlore.dev> <125520.patch.764d1c0382c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125520#discussion_r644930795
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/go.section.md b/doc/languages-frameworks/go.section.md
> @@ -114,21 +114,23 @@ Both `buildGoModule` and `buildGoPackage` can be tweaked to behave slightly diff
> [...]
>  ```nix
> -  buildFlagsArray = ''
> -    -ldflags=
> -    -X main.Version=${version}
> -    -X main.Commit=${version}
> -  '';
> +  ldflags = [
> +    "-X main.Version=${version}"

```suggestion
    "-s" "-w"
    "-X main.Version=${version}"
```
