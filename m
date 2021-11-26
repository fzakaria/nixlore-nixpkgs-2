From: "dottedmag" <dottedmag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `yescrypt` user passwords do not function
Date: Fri, 26 Nov 2021 09:25:31 +0000
Message-ID: <147312.c979817318@nixpkgs.nixlore.dev>
In-Reply-To: <147312@nixpkgs.nixlore.dev>
References: <147312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147312#issuecomment-979817318
X-GitHub-Login: dottedmag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enabling libxcrypt in `linux-pam` makes at least `login` and SSH accept yescrypt-hashed passwods.

I'm not sure about the rest of the system: there is too much use of `libcrypt.so` (see the file attached to #112371) to be sure that all other packages don't access `/etc/shadow` directly.
