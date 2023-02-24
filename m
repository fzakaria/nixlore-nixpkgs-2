From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] croc: 9.6.2 -> 9.6.3
Date: Fri, 24 Feb 2023 12:18:44 +0000
Message-ID: <217654.rc1116915003@nixpkgs.nixlore.dev>
In-Reply-To: <217654.patch.dd50092fdaed@nixpkgs.nixlore.dev>
References: <217654@nixpkgs.nixlore.dev> <217654.patch.dd50092fdaed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217654#discussion_r1116915003
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/croc/test-local-relay.nix b/pkgs/tools/networking/croc/test-local-relay.nix
> @@ -2,18 +2,24 @@
> [...]
> +    MSG2=$(croc --relay localhost:11111 --yes correct-horse-battery-staple)
> +    # compare
> +    [ "$MSG" = "$MSG2" ] && touch $out
>    '';
> +
> +  __darwinAllowLocalNetworking = true;
> +
> +  meta.timeout = 300;

```suggestion
  meta = {
    timeout = 300;
    broken = stdenv.isDarwin;
  };
```
