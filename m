From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onlyoffice-bin: init at 6.1.0
Date: Sun, 14 Mar 2021 23:27:10 +0000
Message-ID: <116343.rc593979227@nixpkgs.nixlore.dev>
In-Reply-To: <116343.rc593961809@nixpkgs.nixlore.dev>
References: <116343@nixpkgs.nixlore.dev> <116343.rc593961809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116343#discussion_r593979227
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/onlyoffice-bin/default.nix b/pkgs/applications/office/onlyoffice-bin/default.nix
> @@ -0,0 +1,163 @@
> [...]
> +  #
> +  # into `~/.local/share/fonts/`, otherwise the default template fonts, and
> +  # things like bullet points, will not look as expected.
> +
> +  # TODO: Find out which of these fonts we'd be allowed to distribute along
> +  #       with this package, or how to make this easier for users otherwise.
> +
> +  noto-fonts-cjk = fetchurl {


@GTrunSec You add fonts here: https://github.com/GTrunSec/onlyoffice-desktopeditors-flake/blob/6a404e6916a39e8b51211d64c438a3b25d139013/flake.nix#L70-L71

@LEXUGE You add fonts here:

https://github.com/icebox-nix/iceberg/blob/a49fa345b53cdf51a480cb53623a8194fb2d4b56/pkgs/office/onlyoffice-bin/default.nix#L67

Can any of you tell whether these fonts are strictly necessary in onlyoffice?

As far as I understand, OnlyOffice should pick up the system fonts and the ones in `~/.local/share/fonts`.

Do you think it would be OK to remove the fonts installation as done here so far, or did you find them to be necessary? Both of them seem to be for non-Latin alphabets, and I'm not really an expert at testing for those.
