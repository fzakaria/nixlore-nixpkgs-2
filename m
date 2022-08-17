From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keter: init at 2.0.1
Date: Wed, 17 Aug 2022 09:07:55 +0000
Message-ID: <162484.c1217721187@nixpkgs.nixlore.dev>
In-Reply-To: <162484@nixpkgs.nixlore.dev>
References: <162484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162484#issuecomment-1217721187
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unrelated to the review but I don't understand why you need all of this instead of having two instances of your app behind a nginx load balancer to get all the same effects without all of the hassle keter brings.

I've a hard time imagining how this would work.
So the specific problem we're adressing is slow app boot on startup (due to migrations running, sometimes, but any downtime is basically unnacaptable, random 500 pages due to migrations running are fine though).
A single nixos switch would terminate both apps behind the load balancer, and they'd both slowly boot.
What keter does on the switch now is boot the new app and wait for it to finish booting.
Once done it just swaps out the connection.

Do you mean the load balancer is on a seperate machine and somehow knows
which app is being booted?

please tell me more :slightly_smiling_face:
I'm mainting keter for supercede but if I could replace it with 
a stock solution all the better.
