From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Wed, 04 Jun 2025 16:37:11 +0000
Message-ID: <216245.c2940691757@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-2940691757
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a reason why we dont merge until patches are upstreamed?

Not sure about you but howdy does not work properly for me (and others in this thread). It randomly freezes and has to be killed, otherwise it locks up the original process trying to use PAM. Subsequent authentications are not affected, so I can at least switch to tty2 to kill it.



> Else I'd create a NixUserRepo version of this in the meantime..

I've thought about providing the modules and packages in a separate repo, but the PAM module was not extensible last time I checked. So it requires disabling the system's nixpkgs' PAM module and loading the one from this PR instead.
Anyway, you're free to create a NUR for this, but I'd like to fix the freeze issue before merging this.
