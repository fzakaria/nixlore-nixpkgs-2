From: "COLAMAroro" <COLAMAroro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulsar: init at 1.103.0
Date: Sat, 18 Mar 2023 23:26:31 +0000
Message-ID: <221862.rc1141208271@nixpkgs.nixlore.dev>
In-Reply-To: <221862.rc1141041554@nixpkgs.nixlore.dev>
References: <221862@nixpkgs.nixlore.dev> <221862.rc1141041554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221862#discussion_r1141208271
X-GitHub-Login: COLAMAroro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/pulsar/default.nix b/pkgs/applications/editors/pulsar/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +  ];
> +
> +  dontBuild = true;
> +  dontConfigure = true;
> +
> +  unpackPhase = ''
> +    ar p $src data.tar.xz | tar xJ ./usr/ ./opt/
> +  '';

Majority of the code was ported from the previous Atom, which used the Debian package. I'll test out a few things do not depend on ar+tar, but Pulsar now offers raw tarballs (that can probably be fetched with `fetchZip`).
