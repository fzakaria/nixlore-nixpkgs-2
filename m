From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hydra: add doas for running as postgresql superuser
Date: Mon, 07 Jun 2021 17:51:14 +0000
Message-ID: <126094.c856140891@nixpkgs.nixlore.dev>
In-Reply-To: <126094@nixpkgs.nixlore.dev>
References: <126094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126094#issuecomment-856140891
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fwiw I am not keen on peppering `doas | sudo` support around the NixOS tree. Instead, I would prefer to use multiple services, running as the user they should run as, doing these pieces, then making them run in the correct order using before / after / requires directives. I'm also not keen on these services diverging significantly from nixos/hydra's service file.
