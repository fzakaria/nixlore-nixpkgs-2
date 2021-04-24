From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-review: 2.0.0 -> 2.1.0
Date: Sat, 24 Apr 2021 09:01:13 +0000
Message-ID: <120485.rc619629802@nixpkgs.nixlore.dev>
In-Reply-To: <120485.patch.f3a2bf7109ca@nixpkgs.nixlore.dev>
References: <120485@nixpkgs.nixlore.dev> <120485.patch.f3a2bf7109ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120485#discussion_r619629802
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-review/default.nix b/pkgs/applications/version-management/git-review/default.nix
> @@ -1,26 +1,38 @@
> [...]
> -    sha256 = "0dkyd5g2xmvsa114is3cd9qmki3hi6c06wjnra0f4xq3aqm0ajnj";
> +    hash = "sha256-3A1T+/iXhNeMS2Aww5jISoiNExdv9N9/kwyATSuwVTE=";
>    };
>  
> -  propagatedBuildInputs = [ pbr requests setuptools ];
> +  propagatedBuildInputs = [
> +    pbr
> +    requests

It looks like that `pbr` is not needed during run-time. Could you please check it?

```suggestion
  nativeBuildInputs = [
    pbr
  ];

  propagatedBuildInputs = [
    requests
```
