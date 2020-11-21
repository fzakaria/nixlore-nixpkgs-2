From: "reyman" <reyman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpg path of pinentry listed by nixos is not installed ...
Date: Sat, 21 Nov 2020 20:57:29 +0000
Message-ID: <97861.c731635599@nixpkgs.nixlore.dev>
In-Reply-To: <97861@nixpkgs.nixlore.dev>
References: <97861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97861#issuecomment-731635599
X-GitHub-Login: reyman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right @jasoncarr0 @flokli , i had the same problem without any config for gpg-agent in my configuration.nix.
To reproduce, take a live cd : 
- nix-env -iA nixos.gnupg
- nix-env -iA nixos.pinentry-curses
- nano ~/.gnupg/gpg-agent.conf, add `pinentry-program /home/nixos/.nix-profile/bin/pinentry`
- gpgconf --check-programs 
- gpgconf --reload gpg-agent

Return `pinentry:Passphrase Entry:/nix/store/przl7lwjkpfd3hml0rrmfq331jggn7db-gnupg-2.2.19/bin/pinentry:0:0:` 
which don't exist.

Another problem : 
`[nixos@nixos:~/.gnupg]$ ls -l ~/.nix-profile/bin/pinentry*`
return 
```
lrwxrwxrwx 1 root root 71 Jan  1  1970 /home/nixos/.nix-profile/bin/pinentry -> /nix/store/pahxcgryyrh4cj8yc6nq1537k5867021-pinentry-1.1.0/bin/pinentry
```

pinentry-curse don't exist, see https://github.com/NixOS/nixpkgs/issues/95777 ...
