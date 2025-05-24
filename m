From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add upgradeFrom option to upgrade from an old postgresql version
Date: Sat, 24 May 2025 14:13:01 +0000
Message-ID: <129285.c2906852768@nixpkgs.nixlore.dev>
In-Reply-To: <129285@nixpkgs.nixlore.dev>
References: <129285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129285#issuecomment-2906852768
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi :wave: 

First of all, I think nobody likes the current state of affairs quite much.

The reason why I'm pushing back on proposals that are effectively extending the status-quo is that we had to painfully learn in the past, that piling more shell-code in random places on top of each other is a maintenance disaster. To give an example, there was a lot of fixup required in https://github.com/NixOS/nixpkgs/pull/266270  because of the way ensureUsers is implemented.

Other downsides of these approaches are: NixOS manages state, but provides zero way to roll it back and poor communication (you only see logs from the `systemctl status` output if a unit fails to start in switch-to-configuration).

Now to the more positive part: I submitted my bachelor's thesis yesterday where I've been exploring a way to integrate these kinds of operations in a little better manner into NixOS activation.

I do intend to polish the codebase after a short break and open it up for discussion because I also want to be able to have better statemanagement in NixOS. You'll need a bit more patience though until something will happen on that end :) 

> Declaring “PostgreSQL should now be v16” feels like the right level of abstraction to me (having to craft custom shell scripts as the NixOS manual suggests does not!).

Agreed and this is the desired outcome.
