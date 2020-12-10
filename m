From: "reyman" <reyman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to authenticate with gpg on ssh session with initrd gpgcard option activated
Date: Thu, 10 Dec 2020 16:59:13 +0000
Message-ID: <106563.c742652587@nixpkgs.nixlore.dev>
In-Reply-To: <106563@nixpkgs.nixlore.dev>
References: <106563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106563#issuecomment-742652587
X-GitHub-Login: reyman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok i found a weird way to get `gpg --card-status` working : 

1 - connect to remote initrd ssh 
2 - remove all socket `~/crypt-ramfs/.gnupg`
2 - `pkill gpg-agent`
2 - disconnect
3 - reconnect
4 - search the good gpg package with `which gpg`
5 - run the gpg with good homedir : 

` /nix/store/gf17pa61cwvf41xggq3q8cv6wrw46jaq-extra-utils/bin/gpg --homedir /crypt-ramfs/.gnupg --card-status`

Each time you need to `pkill gpg-agent` and `rm /crypt-ramfs/gnupg/S*` , disconnect, reconnect when you re running this command... If you don't do that, you have this error : 

```
~ #  /nix/store/gf17pa61cwvf41xggq3q8cv6wrw46jaq-extra-utils/bin/gpg --homedir /crypt-ramfs/.gnupg --card-status
gpg: failed to start agent '/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gnupg-2.2.23/bin/gpg-agent': No such file or directory
gpg: can't connect to the agent: No such file or directory
gpg: OpenPGP card not available: No agent running

```

Works manually to decrypt passphrase, 
**but don't resolve the problem of "No gpg Card to appear...." during initrd boot.**
