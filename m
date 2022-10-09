From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl-impersonate: init at 0.5.4 and replace curl-impersonate-bin
Date: Sun, 09 Oct 2022 10:45:21 +0000
Message-ID: <194310.rc990771548@nixpkgs.nixlore.dev>
In-Reply-To: <194310.patch.e28c49d86d43@nixpkgs.nixlore.dev>
References: <194310@nixpkgs.nixlore.dev> <194310.patch.e28c49d86d43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194310#discussion_r990771548
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl-impersonate/default.nix b/pkgs/tools/networking/curl-impersonate/default.nix
> @@ -1,27 +1,188 @@
> [...]
>    };
> +in
> +
> +symlinkJoin rec {
> +  pname = "curl-impersonate";
> +  inherit (passthru.curl-impersonate-ff) version meta;
> +
> +  name = "${pname}-${version}";

```suggestion
  name = "${pname}-${version}";
  inherit (passthru.curl-impersonate-ff) version meta;
```
