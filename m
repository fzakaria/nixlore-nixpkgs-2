From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] logseq: init at 0.0.13
Date: Thu, 18 Mar 2021 19:15:15 +0000
Message-ID: <116745.rc597168762@nixpkgs.nixlore.dev>
In-Reply-To: <116745.patch.1c126c119e64@nixpkgs.nixlore.dev>
References: <116745@nixpkgs.nixlore.dev> <116745.patch.1c126c119e64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116745#discussion_r597168762
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/logseq/default.nix b/pkgs/applications/misc/logseq/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://github.com/logseq/logseq/releases/download/${version}/logseq-linux-x64-${version}.AppImage";
> +    sha256 = "0a7c33f7d5ylcy6lqkpxp78wwyi4n5q4jdy7b8nx7p34sn2jnpf7";
> +    name = "${pname}-${version}.AppImage";
> +  };
> +
> +  appimageContents = appimageTools.extractType2 {

```suggestion
  appimageContents = appimageTools.extract {
```
extractType2 is deprecated.
