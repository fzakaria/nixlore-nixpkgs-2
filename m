From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamerpresenter: init at 0.1.1
Date: Tue, 07 Jul 2020 06:52:03 +0000
Message-ID: <92480.rc450646726@nixpkgs.nixlore.dev>
In-Reply-To: <92480.patch.e2b498ff0861@nixpkgs.nixlore.dev>
References: <92480@nixpkgs.nixlore.dev> <92480.patch.e2b498ff0861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92480#discussion_r450646726
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/beamerpresenter/default.nix b/pkgs/applications/office/beamerpresenter/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +      substituteInPlace $f --replace '#include <poppler-' '#include <poppler/qt5/poppler-'
> +    done
> +  '';
> +
> +  installPhase = ''
> +    install -m755 beamerpresenter -Dt $out/bin/
> +    install -m644 man/beamerpresenter.1 -Dt $out/share/man/man1/
> +    install -m644 man/beamerpresenter.conf.5 -Dt $out/share/man/man5/

Use `installManPage` from `installShellFiles`.
