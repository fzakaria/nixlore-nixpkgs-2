From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcomix3: init at 20201123
Date: Thu, 26 Nov 2020 00:17:26 +0000
Message-ID: <104908.c734003413@nixpkgs.nixlore.dev>
In-Reply-To: <104908@nixpkgs.nixlore.dev>
References: <104908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104908#issuecomment-734003413
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But just adding it to buildInputs will not be sufficient. That will
only cause it to be on PATH during the build. If you want it to be
available at runtime as well, you will need to use wrappers.

On Wed, Nov 25, 2020 at 16:09, Ryan Mulligan <notifications@github.com>
wrote:
> @ryantm commented on this pull request.
>
> In pkgs/applications/graphics/mcomix3/default.nix:
>
> > +  '';
> +
> +  # The tests seem to be broken upstream
> +  #checkInputs = [ python3Packages.pytest ];
> +  #checkPhase = ''
> +  #  HOME=$TMPDIR pytest
> +  #'';
> +  # pythonImportsCheck = [ "mcomix" ];
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "Comic book reader and image viewer; python3 fork
> of mcomix";
> +    longDescription = "User-friendly, customizable image viewer,
> specifically designed to handle comic books and manga supporting a
> variety of container formats (including CBR, CBZ, CB7, CBT, LHA and
> PDF)";
> +    homepage = "https://github.com/multiSnow/mcomix3";
> +    changelog =
> "https://github.com/multiSnow/mcomix3/blob/gtk3/ChangeLog";
> +    license = licenses.gpl2Plus;
> @SuperSandro2000 Right, they won't be able to build this.
> @con-f-use If unrar is critical to how it works, I'd say leave it how
> it is. If not, then your unrarSupport change sounds good.
>
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub, or unsubscribe.
>
