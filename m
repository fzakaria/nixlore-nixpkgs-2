From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] popsicle: init at unstable-2021-12-20
Date: Fri, 31 Dec 2021 12:49:25 +0000
Message-ID: <152856.rc776999363@nixpkgs.nixlore.dev>
In-Reply-To: <152856.patch.d2e6d89ba704@nixpkgs.nixlore.dev>
References: <152856@nixpkgs.nixlore.dev> <152856.patch.d2e6d89ba704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152856#discussion_r776999363
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/popsicle/default.nix b/pkgs/tools/misc/popsicle/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +, gdk-pixbuf
> +, gtk3
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "popsicle";
> +  version = "b02ebf5f2e6c18777453ca9a144d69689a6fa901";
> +  src = fetchFromGitHub {

```suggestion
  version = "";

  src = fetchFromGitHub {
```
Why are we not using the latest release?
But if you really want the latest commit from right now, the version should be `unstable-yyyy-mm-dd` and the commit Sha should be specified in the rev of the fetcher.
