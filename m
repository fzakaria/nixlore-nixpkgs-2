From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mmv: 1.01b -> 2.0
Date: Sun, 02 May 2021 14:46:14 +0000
Message-ID: <116518.rc624706173@nixpkgs.nixlore.dev>
In-Reply-To: <116518.rc624705732@nixpkgs.nixlore.dev>
References: <116518@nixpkgs.nixlore.dev> <116518.rc624705732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116518#discussion_r624706173
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mmv/default.nix b/pkgs/tools/misc/mmv/default.nix
> @@ -1,49 +1,30 @@
> [...]
> -  postInstall = ''
> -    for variant in mcp mad mln
> -    do
> -      ln -s mmv "$out/bin/$variant"
> -      ln -s mmv.1 "$out/share/man/man1/$variant.1"
> -    done
> -  '';
> +  nativeBuildInputs = [ gengetopt m4 git gnupg perl autoconf automake help2man pkg-config ];

I wish I knew, the bootstrap script fails if it's not detected.

```
# Build prerequisites
buildreq='
        git        1.5.5   https://git-scm.com
        gpg        1.4.11  https://www.gnupg.org
        gengetopt  2.23    https://www.gnu.org/s/gengetopt
        help2man   1.29    https://www.gnu.org/s/help2man
        perl       5.5     https://perl.com
        tar        -       https://www.gnu.org/s/tar
'
```
