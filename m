From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whatmp3: init at 3.8
Date: Mon, 06 Jul 2020 06:33:08 +0000
Message-ID: <92296.rc450009542@nixpkgs.nixlore.dev>
In-Reply-To: <92296.patch.6329518af371@nixpkgs.nixlore.dev>
References: <92296@nixpkgs.nixlore.dev> <92296.patch.6329518af371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92296#discussion_r450009542
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/whatmp3/default.nix b/pkgs/applications/audio/whatmp3/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    sha256 = "0vqczxdk90sdld0yxgc1kknlyszmb4ys1bhr53n39nbhgwssh1df";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  postPatch = ''
> +    substituteInPlace config.mk --replace /usr/local $out
> +    substituteInPlace whatmp3.py --replace "#!/usr/bin/env python3" "#!${python3}/bin/python3"

This should be automatic if you add `python3` to `buildInputs`.
