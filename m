From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: apply RFC0042 and harden the service
Date: Fri, 24 Jul 2020 07:25:13 +0000
Message-ID: <92106.c663384479@nixpkgs.nixlore.dev>
In-Reply-To: <92106@nixpkgs.nixlore.dev>
References: <92106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92106#issuecomment-663384479
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Tested this on top of 20.03. Everything seems to work fine. the default listen-port of the rpc changed so I had to add `rpc-bind-address = "0.0.0.0";` to my transmisson settings. This change of default behavior should probably be mentioned in the release-notes.
> 
> Hmm, `services.transmission.port` default was `9091` and so the new `services.transmission.settings.rpc-port` has the same default, what I can see that has changed is that now `services.transmission.port` can no longer have a default, and thus must be defined if used (eg. in a firewall). But I don't understand why changing `rpc-bind-address` would fix something related to the listening port.
> 
> On another topic, in `SystemCallFilter=` I will try to replace "@system.service" which is arguably too big, by smaller groups of syscalls, using `perf` as I've done there for another service: [4b852dc#diff-ebc01032412e785b55086856203a35b5R53](https://github.com/NixOS/nixpkgs/commit/4b852dc970e302b9b99386f4d11f6407db99b326#diff-ebc01032412e785b55086856203a35b5R53) This has the potential to break the service because I won't be able to test all the features of `transmission-daemon`.

Using perf might be fine for now but is not really future proof. I think in that case its better for upstream to maintain such a filter...
