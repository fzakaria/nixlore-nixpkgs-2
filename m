From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcloud: Init at 1.8.8
Date: Sat, 31 Oct 2020 15:03:22 +0000
Message-ID: <91182.rc515505700@nixpkgs.nixlore.dev>
In-Reply-To: <91182.patch.f53291425a9f@nixpkgs.nixlore.dev>
References: <91182@nixpkgs.nixlore.dev> <91182.patch.f53291425a9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91182#discussion_r515505700
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/pcloud/default.nix b/pkgs/applications/networking/pcloud/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +
> +  appimageContents = appimageTools.extractType2 {
> +    inherit name;
> +    src = "${src}/pcloud";
> +  };
> +
> +in stdenv.mkDerivation {
> +  inherit name;

We are trying to have pname in the derivations for meta-data purposes. I think you could do:
```suggestion
  inherit pname version;
```
