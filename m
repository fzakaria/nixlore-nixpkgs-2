From: "priegger" <priegger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: factorio: unable to run the campaign
Date: Wed, 01 Jul 2020 07:53:47 +0000
Message-ID: <91409.c652256616@nixpkgs.nixlore.dev>
In-Reply-To: <91409@nixpkgs.nixlore.dev>
References: <91409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91409#issuecomment-652256616
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the bug report, @mweinelt!

I remember hacking around this once with something like:
```bash
while true; do chmod -R +rw /home/hexa/.factorio/temp; done
```
But this is ugly and not guaranteed to work.

From #73165:

> This is actually a common problem that happens with NixOS.
> It sounds like factorio copies these files from the nix store to some temp directory and wants to write to them, but it doesn't chmod them and make them owned by the proper user. I bet you can fix this on your own by fixing the permissions, and this is a pretty reasonable bug report to submit (I make one for it all the time).

(by @worldofpeace)

> I see three possible ways. Only the third one being correct, imho.
> - Somehow fix the permissions inside /nix/store. I guess it may be hard because AFAIK they're reset to 444 on last installation stage
> - Implement some weird hook using LD_PRELOAD or something like that. We should detect copy being created and fix permissions on the fly.
> - Solve the problem upstream, I would say it's perfectly ok to have master-copy of files read-only. If not, why to copy them in the first place? It's responsibility of Factorio to ensure paths it's going to write to have appropriate permissions.

(by @akamaus)

I'll add a 4th way:
- Create a wrapper script for factorio which creates a cache directory (/var/cache/factorio/$PKG_NAME or something like that?), copies the files over, fixes permissions and starts factorio with the cache directory as scenario/tutorial data directory. If that is possible.

So, the first step would be to file a bug upstream and if they can't fix it or don't want to fix it, I'd try no. 4 next.
