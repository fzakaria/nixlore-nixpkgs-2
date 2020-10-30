From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Init libdatrie, libthai, ibus-engines.libthai; build pango with libthai
Date: Fri, 30 Oct 2020 03:23:13 +0000
Message-ID: <102122.rc514772836@nixpkgs.nixlore.dev>
In-Reply-To: <102122.patch.6b72fd5c3bb2@nixpkgs.nixlore.dev>
References: <102122@nixpkgs.nixlore.dev> <102122.patch.6b72fd5c3bb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102122#discussion_r514772836
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdatrie/default.nix b/pkgs/development/libraries/libdatrie/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  postInstall = ''
> +    installManPage man/trietool.1
> +  '';
> +
> +  meta = with stdenv.lib;{
> +    homepage = "https://linux.thai.net/~thep/datrie/datrie.html";
> +    description = "This is an implementation of double-array structure for representing trie";
> +    license = licenses.lgpl21;

`lgpl21` is unclear, use `lgpl21Plus` or `lgpl21Only`. See https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206 for more details.

Looks like `lgpl21Plus`:

https://github.com/tlwg/libdatrie/blob/d5d104e22fd49a27aed8a1e9c5ccc836600c05e1/datrie/triedefs.h#L6-L9
