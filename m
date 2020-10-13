From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Wordpress improvements
Date: Tue, 13 Oct 2020 16:52:33 +0000
Message-ID: <96910.c707875653@nixpkgs.nixlore.dev>
In-Reply-To: <96910@nixpkgs.nixlore.dev>
References: <96910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96910#issuecomment-707875653
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As far as I understand nix it only changes the service name from the services.wordpress.$name to the current host name the wordpress instance is reachable under, prepended with "wordpress-". This prevents service name clashes if you want to move another service to the old host name.

Goes to show how much I know about the apache nixos module.

> I added an option to allow a mutable wp-content directory but I don't know if this is wanted. I usually use this for trying out new themes and plugins.

AFAIR mutable content is often needed, because that's also where uploaded images and other files are stored.

> I also added a basic phpmyadmin implementation. Maybe I should put it into another pull request?

Yeah, that should probably go in a separate PR.

> Honestly I assume that almost nobody seriously uses this service unmodified because theme updating is currently impossible without loosing settings.

I kind of doubt anybody uses this, as well.

wp4nix is now licensed under the EUPL-1.2, but given that all code is either by me or @SlothOfAnarchy, we can also re-license it if anyone would prefer to have it under any other license.
Moving it to github is possible but not trivial, as we use gitlab ci and it's integrated into our deployment.

>  I got a panic when running wp4nix with removed *.json and *.log files for wordpress 5.5: https://gist.github.com/mohe2015/27fe1bf6db92f3ad6a3a72fba8f596c8 If you want to you can look into it.

If you want to regenerate the json files from scratch, you probably need to create empty (aka containing `{}`) json files, as it barely does any error handling.
Seeing as this was quite literally my first go project, I'm surprised it didn't set your computer on fire ^^
As far as I remember, it also doesn't actually do any version checking with the wordpress version you give it, because… well, because it wasn't necessary for the plugins and themes we use, probably. Maybe it gets used for the languages? We pull those from subversion as well, though.

> Also I don't know how the stateVersion thing should be handled as I don't want to break unstable users' systems but it seems like this is the current way to go. I hope they are watching the repository closely. (I would need to change the stateVersion changes to 20.09 if this actually manages to get merged in the current release cycle, right?)

I haven't used `stateVersion` so far, maybe @aanderse has some insight on that.
