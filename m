From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exifprobe: init at unstable-2018-06-19
Date: Tue, 27 Oct 2020 20:10:02 +0000
Message-ID: <101822.rc512998713@nixpkgs.nixlore.dev>
In-Reply-To: <101822.rc512521876@nixpkgs.nixlore.dev>
References: <101822@nixpkgs.nixlore.dev> <101822.rc512521876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101822#discussion_r512998713
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/exifprobe/default.nix b/pkgs/tools/graphics/exifprobe/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    rev = "ce1ea2bc3dbbe8092b26f41cd89831cafe633d69";
> +    sha256 = "1c1fhc0v1m452lgnfcijnvrc0by06qfbhn3zkliqi60kv8l2isbp";
> +  };
> +
> +  installFlags = [ "DESTDIR=$(out)" ];
> +
> +  postInstall = ''
> +    mv $out/usr/bin $out/bin

``install -Dm755 $out/usr/bin/* -t $out/bin``
