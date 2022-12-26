From: "jakobkukla" <jakobkukla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: 1.7 -> 1.8
Date: Mon, 26 Dec 2022 00:15:56 +0000
Message-ID: <203221.c1364760444@nixpkgs.nixlore.dev>
In-Reply-To: <203221@nixpkgs.nixlore.dev>
References: <203221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203221#issuecomment-1364760444
X-GitHub-Login: jakobkukla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice work :) - The update to 1.8 seems to work fine. `cap_sys_nice` on the other hand doesn't work when sway is used through the home-manager module. Neither running `getcap` on the binary nor `getpcaps` on the pid shows any capabilities. Nice value of the process is also 0 (which is the default if I'm not mistaken). After disabling the hm module all of the above show the expected values.

~Is there a way to make this work with home-manager? Afaik home-manager by itself is not able to set any capabilities.~

EDIT: With the current approach fixing this in home-manager is actually a one line patch. Will open a PR there after this gets merged. Sorry for the noise.
