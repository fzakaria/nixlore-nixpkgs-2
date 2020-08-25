From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] viw: init at 20171029
Date: Tue, 25 Aug 2020 17:53:22 +0000
Message-ID: <96285.rc476633781@nixpkgs.nixlore.dev>
In-Reply-To: <96285.rc476514957@nixpkgs.nixlore.dev>
References: <96285@nixpkgs.nixlore.dev> <96285.rc476514957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96285#discussion_r476633781
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/viw/default.nix b/pkgs/applications/editors/viw/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  buildPhase = "CC=cc make build";
> +  checkPhase = ''
> +    make -C tests test-command test-buffer test-state
> +  '';
> +  installPhase = ''
> +    install -dm 755 ${placeholder "out"}/bin ${placeholder "out"}/share/doc/${pname}
> +    install -m 755 viw ${placeholder "out"}/bin
> +    install -m 644 README.md ${placeholder "out"}/share/doc/${pname}

If it does work without placeholder, then I can change it. No problem to me.
