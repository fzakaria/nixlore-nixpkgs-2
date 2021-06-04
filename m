From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nixos-vm/tests: Refactor nixos-vm tests
Date: Fri, 04 Jun 2021 07:38:31 +0000
Message-ID: <125418.c854445707@nixpkgs.nixlore.dev>
In-Reply-To: <125418@nixpkgs.nixlore.dev>
References: <125418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125418#issuecomment-854445707
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey friends,

i don't like the VLAN class as it is now: if you instantiate it, you have a struct full of non-initialized things that are all `optional`, and then you need to `start` it. 

in order to properly follow the OO RAII concept, the constructor should do the start and throw exceptions if something fails. then the types of the members become simpler by not having to be `optional` and for the user it is clear that if you have an instance, then it is properly initialized as you can't have that inbetween-state.
