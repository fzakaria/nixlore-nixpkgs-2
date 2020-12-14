From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mosh: When installed via nix-env on linux server, client returns "The locale requested by LANG=en_US.UTF-8 isn't available here"
Date: Mon, 14 Dec 2020 01:40:43 +0000
Message-ID: <90523.c744115482@nixpkgs.nixlore.dev>
In-Reply-To: <90523@nixpkgs.nixlore.dev>
References: <90523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90523#issuecomment-744115482
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like wrapping mosh-server and setting locale_archive fixes this

If mosh-server is replaced with a shell script containing

`LOCALE_ARCHIVE=/nix/store/882mhz4g2284w3avgrlb0jhzi0nr7xmr-glibc-locales-2.32/lib/locale/locale-archive /nix/store/0w02jqxdfjr78ylxdmrdl2jka5c9jnmh-mosh-1.3.2/bin/mosh-server`, it works
