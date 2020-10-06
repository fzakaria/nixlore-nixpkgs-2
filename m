From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Wordpress improvements
Date: Tue, 06 Oct 2020 17:03:57 +0000
Message-ID: <96910.c704417506@nixpkgs.nixlore.dev>
In-Reply-To: <96910@nixpkgs.nixlore.dev>
References: <96910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96910#issuecomment-704417506
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ajs124 Thanks a lot for the review.

1. I'm assuming you are referring to this commit: https://github.com/NixOS/nixpkgs/commit/39ed207a0c043fbd2b915d86bbbac1e4ad8c34ef?w=1. As far as I understand nix it only changes the service name from the services.wordpress.$name to the current host name the wordpress instance is reachable under, prepended with "wordpress-". This prevents service name clashes if you want to move another service to the old host name.
**Edit: There are some issues with naming: hostName usually actually means siteName (so not changeable) but I didn't want to further complicate this PR with variable name changes.** 
2. I decided to remove the plugins and themes completely in favor of your approach.
3. I added instructions to the theme path change.
4. I think wordpress core stores the old url in the database but these variables always override the value. But you are right that some/most plugins and themes are incompatible. I removed setting WP_HOME and WP_SITEURL but still added instructions on how to change the hostName as these seem useful.
5. yes

I added an option to allow a mutable wp-content directory but I don't know if this is wanted. I usually use this for trying out new themes and plugins.

I also added a mention to wp4nix if that is fine with you.

I also added a basic phpmyadmin implementation. Maybe I should put it into another pull request?

Honestly I assume that almost nobody seriously uses this service unmodified because theme updating is currently impossible without loosing settings.

P.S. It would be great if you could add a license to https://git.helsinki.tools/helsinki-systems/wp4nix. Also hosting on github may be beneficial so contributions are possible (If you want to deal with them).
I got a panic when running wp4nix with removed *.json and *.log files for wordpress 5.5: https://gist.github.com/mohe2015/27fe1bf6db92f3ad6a3a72fba8f596c8 If you want to you can look into it.

I would appreciate it if you could do a second round of reviewing.

Also I don't know how the stateVersion thing should be handled as I don't want to break unstable users' systems but it seems like this is the current way to go. I hope they are watching the repository closely. (I would need to change the stateVersion changes to 20.09 if this actually manages to get merged in the current release cycle, right?)
