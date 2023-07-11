From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Tue, 11 Jul 2023 18:17:06 +0000
Message-ID: <177272.c1631279737@nixpkgs.nixlore.dev>
In-Reply-To: <177272@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#issuecomment-1631279737
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Something that could be implemented using today's Nix, is an extra function on the module system types for the purpose of getting all the type errors that originate from that type for some value.

I've thought about that, but a quick glance at all the locations where `throw` is used in that corner tells me this is going to be some bigger operation, and that I'm not proficient enough in the code's details to do this myself.

Regardless, for meta type checks, I've noticed that using the module system for default values cannot work, as using this would be too performance heavy and the optional nature of the check means that the remaining code could not rely on default values being present. ~~I have some ideas, although they will probably be implemented in a separate PR.~~ Edit: turns out I'm too confused by what the hell is going on in this code base right now, had to drop that idea as well
