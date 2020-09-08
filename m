From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] filebot: init at 4.9.1
Date: Tue, 08 Sep 2020 13:51:25 +0000
Message-ID: <97298.rc484936954@nixpkgs.nixlore.dev>
In-Reply-To: <97298.patch.b1423ee641f1@nixpkgs.nixlore.dev>
References: <97298@nixpkgs.nixlore.dev> <97298.patch.b1423ee641f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97298#discussion_r484936954
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/filebot/default.nix b/pkgs/applications/video/filebot/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  version = "4.9.1";
> +
> +  src = fetchurl {
> +    url = "https://get.filebot.net/filebot/FileBot_${version}/FileBot_${version}-portable.tar.xz";
> +    sha256 = "0l496cz703mjymjhgmyrkqbfld1bz53pdsbkx00h9a267j22fkms";
> +  };
> +
> +  unpackPhase = ''tar xvf $src'';

```suggestion
  unpackPhase = "tar xvf $src";
```
Is this line necessary? Would it work if commented out? 

Typically one-liners don't use the multi-line ``''multi-line\ntext''`` syntax.
