From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jamesdsp: init at 2.3
Date: Tue, 08 Feb 2022 01:45:04 +0000
Message-ID: <154158.rc801201204@nixpkgs.nixlore.dev>
In-Reply-To: <154158.patch.e8b502fc7250@nixpkgs.nixlore.dev>
References: <154158@nixpkgs.nixlore.dev> <154158.patch.e8b502fc7250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154158#discussion_r801201204
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/jamesdsp/default.nix b/pkgs/applications/audio/jamesdsp/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    repo = "JDSP4Linux";
> +    fetchSubmodules = true;
> +    rev = version;
> +    hash = "sha256-Hkzurr+s+vvSyOMCYH9kHI+nIm6mL9yORGNzY2FXslc=";
> +  };
> +
> +  patches = [
> +    (fetchpatch {

Explain why this patch is needed. Something like this:

```suggestion
    # src.pro: added PREFIX config var; remove it when next release arrives
    (fetchpatch {
```
