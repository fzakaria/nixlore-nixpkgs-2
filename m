From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gajim: 1.2.2 -> 1.3.2, pythonPackages.nbxmpp: 1.0.2 -> 2.0.2
Date: Wed, 05 May 2021 07:16:27 +0000
Message-ID: <121718.rc626313592@nixpkgs.nixlore.dev>
In-Reply-To: <121718.rc625965306@nixpkgs.nixlore.dev>
References: <121718@nixpkgs.nixlore.dev> <121718.rc625965306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121718#discussion_r626313592
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nbxmpp/default.nix b/pkgs/development/python-modules/nbxmpp/default.nix
> @@ -1,26 +1,31 @@
> [...]
> -    url = "https://dev.gajim.org/gajim/python-nbxmpp/repository/archive.tar.bz2?"
> -        + "ref=${name}";
> -    sha256 = "1rhzsakqrybzq5j5b9400wjd14pncph47c1ggn5a6f3di03lk4az";
> +  src = fetchFromGitLab {
> +    domain = "dev.gajim.org";
> +    owner = "gajim";
> +    repo = "python-nbxmpp";
> +    rev = "nbxmpp-${version}";

Thanks a lot for your time having a look at this pull request!

However, due to this suggested change: I don't want to come off as being ungracious, but is this really necessary? This neither increases readability nor avoids redundancies when updating, since the name is unlikely to change.
