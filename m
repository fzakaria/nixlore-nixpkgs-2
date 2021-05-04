From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gajim: 1.2.2 -> 1.3.2, pythonPackages.nbxmpp: 1.0.2 -> 2.0.2
Date: Tue, 04 May 2021 17:20:29 +0000
Message-ID: <121718.rc625965306@nixpkgs.nixlore.dev>
In-Reply-To: <121718.patch.10dfec31b6f3@nixpkgs.nixlore.dev>
References: <121718@nixpkgs.nixlore.dev> <121718.patch.10dfec31b6f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121718#discussion_r625965306
X-GitHub-Login: drewrisinger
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

```suggestion
    rev = "${pname}-${version}";
```
