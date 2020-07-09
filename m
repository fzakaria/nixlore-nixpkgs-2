From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/molly-brown: init
Date: Thu, 09 Jul 2020 11:30:32 +0000
Message-ID: <92220.c656073632@nixpkgs.nixlore.dev>
In-Reply-To: <92220@nixpkgs.nixlore.dev>
References: <92220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92220#issuecomment-656073632
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ehmry I didn't initially realize this is a web server... in this case `DynamicUser` *may* not be appropriate (as a default). Sorry for potentially steering you down the wrong path there :disappointed: 

I took a quick pass at the module to explain more along the lines of what I was thinking with `settings`. See my work [here](https://github.com/aanderse/nixpkgs/commit/452adcf2cfd87a39fd77e3c5fd999c86fd74e814). Note that we still have some regular options, which can be used by NixOS to provide extra value (like say adding an `openFirewall` option), and then the `settings` option which more detailed configuration can go into. The `settings` option absorbs all the regular options, but still allows users to override those via `services.molly-brown.settings.Port = lib.mkForce 4000;`.

How does this look?
