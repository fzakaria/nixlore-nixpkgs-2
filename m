From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git 2.35.2 breaks nixos-rebuild with flake repo owned by non-root user
Date: Sun, 01 May 2022 09:07:17 +0000
Message-ID: <169193.c1114178372@nixpkgs.nixlore.dev>
In-Reply-To: <169193@nixpkgs.nixlore.dev>
References: <169193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169193#issuecomment-1114178372
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose `nixos-rebuild` only needs root to modify files owned by root.
In that case you can bypass this nonsense by giving yourself `CAP_DAC_OVERRIDE`, run with doas/sudo:
```
capsh --caps='cap_setpcap,cap_setuid,cap_setgid+ep cap_dac_override+ip' \
      --user=$USER --addamb=cap_dac_override -- -c 'nixos-rebuild test'
```
In general, it's better to be explicit in what capabilities you're giving to a program rather run blindly running everything as root. (of course, capsh sucks, make an alias/script to simplify that)
