From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware/printers: stop cupsd when unneeded
Date: Wed, 07 Dec 2022 15:12:36 +0000
Message-ID: <203454.c1341111625@nixpkgs.nixlore.dev>
In-Reply-To: <203454@nixpkgs.nixlore.dev>
References: <203454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203454#issuecomment-1341111625
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I figured it out: there's a dumb "stateless" mode that just wipes all cups directories on starting the service. I tried a bunch of hacks, including wrapping cupsd and hijacking `sd_notify` communication, to try to set up the printers during socket activation, but it's not possible. With the stateless mode the service must be left running, as it currently does.
