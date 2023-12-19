From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Tue, 19 Dec 2023 00:30:51 +0000
Message-ID: <251687.c1861910803@nixpkgs.nixlore.dev>
In-Reply-To: <251687@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#issuecomment-1861910803
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking at this! I started replying earlier and got interrupted, so lost my text, oh well.

Regarding how to work together -- I'm not fussy, adding commits on top of my branch somewhere that I can take (either a PR to my branch or just a stray branch somewhere, I can take the patches) is probably the most convenient for me. That'll work out somehow.

For nginx config (simple vs complex), I'm running this on a very weak atom so every bit helps and I'm not quite sure about the 3000 simultaneous users (pages are already pretty slow to load with the "advanced" config!); but I agree we can do this in two steps. Let's go with simple config now and I can try to add static paths etc later the proper way.

For the RFC42 bit, I'm not sure what you've done with the snippet you pasted (which is why I'd prefer to see patches, I'd need to copy this out somewhere to take a diff myself and really low on time right now)... My opinion is that the cryptpad settings themselves (config.js generation) is good enough as is -- I agree if we could hide some of the paths somehow the documentation would be better but this isn't a priority for me, and having settings like this already allows for users to add settings I didn't prepare myself (which is what I understand of RFC42 -- this is easily extensible without touching the module).
What we'd need to do is get rid of the `nginxConfig = ''...` snippet and do this through `services.nginx.virtualhosts.... = { ... }` instead, so settings can be properly processed/overridden as required.

My understanding is that this is the only piece of work that really needs to be sorted out before this can be merged?

As I'm short of time I'd also appreciate if you could rebase the commits and update the release note for the current rl.md, but this isn't difficult if you've got the nginx config sorted out I can find a moment to do it.

Cheers!
