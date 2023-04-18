From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dayon: init at 11.0.7
Date: Tue, 18 Apr 2023 15:02:12 +0000
Message-ID: <226155.rc1170175628@nixpkgs.nixlore.dev>
In-Reply-To: <226155.patch.3b55cf992cb0@nixpkgs.nixlore.dev>
References: <226155@nixpkgs.nixlore.dev> <226155.patch.3b55cf992cb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226155#discussion_r1170175628
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/dayon/default.nix b/pkgs/applications/networking/remote/dayon/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-3TbJVM5po4aUAOsY7JJs/b5tUzH3WGnca/H83IeMQ2s=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace resources/deb/dayon_assisted.desktop resources/deb/dayon_assistant.desktop \
> +      --replace "Exec=/usr/bin" "Exec=$out/bin" \
> +      --replace "Icon=/usr/bin/dayon/dayon.png" "Icon=dayon.png"

You could propose a patch to upstream to make it more portable for everyone.
