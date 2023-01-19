From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsbkb: init at 1.1
Date: Thu, 19 Jan 2023 19:11:25 +0000
Message-ID: <211487.rc1081707009@nixpkgs.nixlore.dev>
In-Reply-To: <211487.patch.e3fb7c3314da@nixpkgs.nixlore.dev>
References: <211487@nixpkgs.nixlore.dev> <211487.patch.e3fb7c3314da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211487#discussion_r1081707009
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/rsbkb/default.nix b/pkgs/tools/text/rsbkb/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    path="$(realpath --canonicalize-missing ./rsbkb)"
> +    for i in $(./rsbkb list) ; do ln -s $path $i ; done
> +    '';
> +
> +  meta = with lib; {
> +    description = "Command line tools to encode/decode things";
> +    homepage = "https://github.com/trou/rsbkb";
> +    changelog = "https://github.com/trou/rsbkb/releases/tag/release-1.1";

Parameterize the release accordingly:


```suggestion
    changelog = "https://github.com/trou/rsbkb/releases/tag/release-${version}";
```
