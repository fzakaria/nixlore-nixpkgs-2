From: "LuisChDev" <LuisChDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nordvpn: init at 3.15.5
Date: Wed, 26 Apr 2023 04:30:16 +0000
Message-ID: <220616.c1522764877@nixpkgs.nixlore.dev>
In-Reply-To: <220616@nixpkgs.nixlore.dev>
References: <220616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220616#issuecomment-1522764877
X-GitHub-Login: LuisChDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello. In trying to apply @Toalaah 's fix to the PR (Thank you! :) ) I ran into a different problem: as of https://github.com/NixOS/nixpkgs/pull/225748, `buildFHSUserEnv` using chroot has been deprecated, use of bubblewrap is recommended instead. 

It took me a while to figure out why I was getting a "read-only file system" error... what's happening is that under the new FHSEnv, since the nordvpn base package includes a `/var/lib/nordvpn` directory, it is being mounted in the FHS environment as read-only. the nordvpn daemon asumes a writable `/var/lib/nordvpn` directory (along with `/etc/resolv.conf`), which is why the module uses an activation script to copy the files to the folder instead.

I will have to figure out how to fix this using the new FHS environment, when I have time, probably on the weekend. In the meantime, I'll revert the changes so that it remains usable on earlier versions of nixpkgs. Thank you for your patience :)
