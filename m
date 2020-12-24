From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchurl: strip query from filename
Date: Thu, 24 Dec 2020 21:06:48 +0000
Message-ID: <107515.rc548748750@nixpkgs.nixlore.dev>
In-Reply-To: <107515.patch.474dfb425953@nixpkgs.nixlore.dev>
References: <107515@nixpkgs.nixlore.dev> <107515.patch.474dfb425953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107515#discussion_r548748750
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -545,12 +545,19 @@ rec {
> [...]
> +       nameFromURLStripQuery "https://bug-220081-attachments.webkit.org/attachment.cgi?id=416707&action=diff&format=raw"
> +       => "attachment.cgi"
> +       nameFromURLStripQuery "http://git.savannah.gnu.org/cgit/mailutils.git/patch/?id=37713b42a501892469234b90454731d8d8b7a3e6"
> +       => "patch"
> +       nameFromURLStripQuery "http://git.savannah.gnu.org/cgit/mailutils.git/patch/"
> +       => "patch"
> +  # */
> +  nameFromURLStripQuery = url: baseNameOf (removeSuffix "/" (head (splitString "?" url)));

Actually why not just make `nameFromURL` do this. I don't think there's a reason anybody would want to include parameters in the derivation name
