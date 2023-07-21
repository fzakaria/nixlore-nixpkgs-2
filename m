From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/acme: limit concurrent certificate generations
Date: Fri, 21 Jul 2023 08:26:45 +0000
Message-ID: <244511.c1645206755@nixpkgs.nixlore.dev>
In-Reply-To: <244511@nixpkgs.nixlore.dev>
References: <244511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244511#issuecomment-1645206755
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey there, thanks for doing this POC! I'm really impressed by the Nix components. I don't have many direct code comments other than maybe making the opening and closing blocks functions, but that may be unnecessary depending on how you feel about my next comment...

I didn't think that locking around the self signed service would be necessary? My understanding from the original ticket was that the network and CPU + memory load of lego was the biggest concern. I know you did some testing though so curious to hear your thoughts.

Secondly, I would still like to explore the possibility of using After= dependency chaining on the units themselves to achieve limited concurrency through systemd alone. It occurred to me that this is something we already do infact - the elected account creation service is marked to run before any other renewals to prevent concurrent account creation from multiple certs at once. We could extend this sort of logic to do a similar round robin pairing of certs with unit relations. I know you said you were keen on the lock solution but would you mind if I explored this option further?
