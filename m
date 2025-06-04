From: "Xyz00777" <Xyz00777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Wed, 04 Jun 2025 17:14:14 +0000
Message-ID: <216245.c2940798986@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-2940798986
X-GitHub-Login: Xyz00777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is there a reason why we dont merge until patches are upstreamed?
> 
> Not sure about you but howdy does not work properly for me (and others in this thread). It randomly freezes and has to be killed, otherwise it locks up the original process trying to use PAM. Subsequent authentications are not affected, so I can at least switch to tty2 to kill it.
> 
> > Else I'd create a NixUserRepo version of this in the meantime..
> 
> I've thought about providing the modules and packages in a separate repo, but the PAM module was not extensible last time I checked. So it requires disabling the system's nixpkgs' PAM module and loading the one from this PR instead. Anyway, you're free to create a NUR for this, but I'd like to fix the freeze issue before merging this.

i think this is more like an pam problem, because i had a similar issue with my fingerprint reader at first login time, and not after relogins. i had to disable the first login otherwise the login would wait until the fingerprint reader times out and than it was able to login
