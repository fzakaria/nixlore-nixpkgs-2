From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mat2: init at 0.12.0
Date: Fri, 12 Mar 2021 00:45:39 +0000
Message-ID: <116005.rc592832224@nixpkgs.nixlore.dev>
In-Reply-To: <116005.patch.c3cdab8fa03f@nixpkgs.nixlore.dev>
References: <116005@nixpkgs.nixlore.dev> <116005.patch.c3cdab8fa03f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116005#discussion_r592832224
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mat2/default.nix b/pkgs/development/python-modules/mat2/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  patches = [
> +    # hardcode paths to some binaries
> +    (substituteAll {
> +      src = ./paths.patch;
> +      bwrap = "${bubblewrap}/bin/bwrap";
> +      exiftool = "${exiftool}/bin/exiftool";
> +      ffmpeg = "${ffmpeg}/bin/ffmpeg";
> +      mimetypes = "${mime-types}/etc/mime.types";

```suggestion
      # required until https://github.com/NixOS/nixpkgs/pull/113908 is merged
      mimetypes = "${mime-types}/etc/mime.types";
```
