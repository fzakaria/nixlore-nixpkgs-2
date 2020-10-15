From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pythonPackages.afdko:_3.5.0_=E2=86=92_3.5.1?=
Date: Thu, 15 Oct 2020 12:30:17 +0000
Message-ID: <100575.rc505501582@nixpkgs.nixlore.dev>
In-Reply-To: <100575.patch.adcb56baaaa3@nixpkgs.nixlore.dev>
References: <100575@nixpkgs.nixlore.dev> <100575.patch.adcb56baaaa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100575#discussion_r505501582
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/afdko/default.nix b/pkgs/development/python-modules/afdko/default.nix
> @@ -1,22 +1,32 @@
> [...]
>    };
>  
> +  # Skip date-dependent test. See
> +  # https://github.com/adobe-type-tools/afdko/pull/1232
> +  # https://github.com/NixOS/nixpkgs/pull/98158#issuecomment-704321117
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/adobe-type-tools/afdko/pull/1232.patch";

please use the commit patch
```suggestion
      url = "https://github.com/adobe-type-tools/afdko/commit/2c36ad10f9d964759f643e8ed7b0972a27aa26bd.patch";
```
