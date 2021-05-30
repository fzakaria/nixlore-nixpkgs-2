From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] yara: 4.0.1 -> 4.0.5
Date: Sun, 30 May 2021 01:45:00 +0000
Message-ID: <124885.rc642004876@nixpkgs.nixlore.dev>
In-Reply-To: <124885.patch.28451dc47f1a@nixpkgs.nixlore.dev>
References: <124885@nixpkgs.nixlore.dev> <124885.patch.28451dc47f1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124885#discussion_r642004876
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/yara/default.nix b/pkgs/tools/security/yara/default.nix
> @@ -30,6 +31,19 @@ stdenv.mkDerivation rec {
> [...]
> +  # cause a build failure. It appears that somewhere between yara 4.0.1 and
> +  # 4.0.5, linking the yara binaries dynamically against libyara.so was broken.
> +  #
> +  # This was already fixed in yara master. Backport the patch to yara 4.0.5.
> +  patches = [
> +    (fetchpatch {
> +      name = "fix-build-with-no-static.patch";
> +      url = "https://github.com/VirusTotal/yara/commit/52e6866023b9aca26571c78fb8759bc3a51ba6dc.diff";

```suggestion
      url = "https://github.com/VirusTotal/yara/commit/52e6866023b9aca26571c78fb8759bc3a51ba6dc.patch";
```

this should be .patch
