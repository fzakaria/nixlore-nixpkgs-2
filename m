From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: provide a pre-made kernel signing key
Date: Sat, 26 Dec 2020 07:27:16 +0000
Message-ID: <107524.c751330044@nixpkgs.nixlore.dev>
In-Reply-To: <107524@nixpkgs.nixlore.dev>
References: <107524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107524#issuecomment-751330044
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default, there is no security issue here. The kernels built by hydra would be just as ~~in~~secure as before.  
The only potential security issue here exists for people who manually customise and build their own kernels with signature enforcement and rely on the ephermerality of the generated key.  
As I said though, it is questionable whether we as upstream should have to worry about breaking such custom configs.

Out of tree module loading should not have changed. I didn't check but logic dictates that, previously, you should not have been able to load OOT modules with signature enforcement because the key required by the kernel was generated during its build process and deleted by the nix-daemon afterwards.  
It would theoretically be possible now actually because the key is known and could be passed to the OOT modules' derivations but since enabling signature enforcement wouldn't provide a security benefit anymore, I don't count that.

I'll check if disabling module signatures completely is possible as that is indeed a cleaner solution, builds are running...
