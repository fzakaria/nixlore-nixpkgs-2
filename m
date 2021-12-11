From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos/luksroot: Add `askForPin` option
Date: Sat, 11 Dec 2021 19:25:52 +0000
Message-ID: <149241.c991757685@nixpkgs.nixlore.dev>
In-Reply-To: <149241@nixpkgs.nixlore.dev>
References: <149241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149241#issuecomment-991757685
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterwilli I do like your proposed solution. There are other uses of `rm -f /crypt-ramfs/passphrase` throughout the luksroot file, including in the functions `do_open_gpg_card`, `do_open_yubikey`, and `do_open_passphrase`. Are you proposing they would also potentially need to be changed? If so, should that be handled in the separate PR so the implementation remains consistent with other luks device opening strategies?
