From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuclear: init at 0.6.6
Date: Mon, 16 Nov 2020 19:45:36 +0000
Message-ID: <102497.rc524528662@nixpkgs.nixlore.dev>
In-Reply-To: <102497.patch.9df15228fcdc@nixpkgs.nixlore.dev>
References: <102497@nixpkgs.nixlore.dev> <102497.patch.9df15228fcdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102497#discussion_r524528662
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/nuclear/default.nix b/pkgs/applications/audio/nuclear/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  name = "${pname}-v${version}";
> +
> +  src = fetchurl {
> +    url = "https://github.com/nukeop/nuclear/releases/download/v${version}/${name}.AppImage";
> +    sha256 = "0c1335m76fv0wfbk07s8r6ln7zbmlqd66052gqfisakl8a1aafl6";
> +  };
> +
> +  appimageContents = appimageTools.extractType2 { inherit name src; };

```suggestion
  appimageContents = appimageTools.extract { inherit name src; };
```
See https://github.com/NixOS/nixpkgs/blob/a6b361d6276b7c413ffea0a28a1a3259d2275e2e/pkgs/build-support/appimage/default.nix#L35-L37
