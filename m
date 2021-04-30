From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS modules: chmod leaves opportunity to leak secrets
Date: Fri, 30 Apr 2021 20:11:47 +0000
Message-ID: <121293.c830354176@nixpkgs.nixlore.dev>
In-Reply-To: <121293@nixpkgs.nixlore.dev>
References: <121293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121293#issuecomment-830354176
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrt acme, [lego will write with 0600 permissions](https://github.com/go-acme/lego/search?q=filePerm), which means that only the acme user can initially read any of the secure files it outputs. The chmod/chgrp/chowns scattered throughout acme.nix are there to either open or correct permissions such that the configured group will be able to read the certs. The [acme-fixperms service](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/security/acme.nix#L65) is there solely to fix insecure permissions that may have existed in past iterations of the module (on upgrading systems). The only possible leak I can see is through the selfsigned service, which applies a chmod 600 after minica is called. I will set the umask on the selfsigned cert generator service instead.
