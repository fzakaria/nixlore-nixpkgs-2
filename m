From: "rtldg" <rtldg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium stable 84.0.4147.125 crashes on startup
Date: Thu, 13 Aug 2020 09:31:50 +0000
Message-ID: <95319.c673372108@nixpkgs.nixlore.dev>
In-Reply-To: <95319@nixpkgs.nixlore.dev>
References: <95319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95319#issuecomment-673372108
X-GitHub-Login: rtldg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the same thing where it can't load `/etc/fonts/fonts.conf` for Bitwarden and Discord.
It seems to have started in https://github.com/NixOS/nixpkgs/pull/93562 
Editing [this file](https://github.com/NixOS/nixpkgs/blob/261b6cb102e15b45652c1337adc87cc9e6b93823/nixos/modules/config/fonts/fontconfig.nix#L182) add in another link to fonts.conf file seems to work.
```
    # fonts.conf
    ln -s ${pkg.out}/etc/fonts/fonts.conf \
           $dst/../fonts.conf
    ln -s ${pkg.out}/etc/fonts/fonts.conf \
          $dst/../../fonts.conf
```
The top command puts it in as `/etc/fonts/2.11/fonts.conf` and I'm not sure if it's needed.

@flokli might know if it matters in that folder.
