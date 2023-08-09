From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] sourcehut: update all component; lots of fixes
Date: Wed, 09 Aug 2023 18:34:45 +0000
Message-ID: <245394.c1671939411@nixpkgs.nixlore.dev>
In-Reply-To: <245394@nixpkgs.nixlore.dev>
References: <245394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245394#issuecomment-1671939411
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that, at this moment, your PR seems to be working. I managed to bring up both `meta` and `git`, and they are reachable from the Internet.

I noticed you have chosen to deprecate `services` through an assertion that makes the build fail. Do you think it is better this way or do you feel like we could just be emitting a warning, so that people with old configs are not confronted with a build failure?

Apart from that, during the setup process I found two sources of frustration that, maybe, we could address in this PR.

The first one is that secret management is terribly inconsistent between secrets that are to be included in the INI files and those that, instead, are accessed by path. Those that are to be written to the INI files are the easiest to manage, as the activation script decrypts them as root and copies their contents verbatim to the INIs, meaning that the secret management utility that one uses (in my case, [agenix](https://github.com/ryantm/agenix)) doesn't have to treat them in any special way. The major issue with secrets that are accessed by path, though, is that _nowhere_ it is written that Sourcehut services run in heavily-restricted chroots, and therefore don't have access to the filesystem. If it weren't for your NixOS configs I found on your repo (thanks for that), I would have never guessed that I had to set the `serviceConfig.BindReadOnlyPaths` just to make the secrets accessible. And this passage is mandatory, as for some reason one cannot opt-out from the mailing service and needs to provide a GPG key pair (maybe another thing that can be improved?).

The other issue is that different services run under different users/groups, meaning that one has to either replicate the secrets and assign each one to the user of the service, or create an ad-hoc group with the various services' users, and assign it the ownership of the shared secrets.

Is there any way in which we could handle secrets better? Personally,  I went for an additional `srhtsec` group that owns the shared secrets, added `gitsrcht` and `metasrht` to it, then created a `/run/sourcehut/secrets` directory and instructed agenix to copy the GPG key there after decription.

Lastly, something still related to the GPG key but that can be solved through documentation: Sourcehut expects keys in armored format, not binary, but this is not told anywhere.

In the coming days, if I have time, I will try to spin up a `build` instance. I'll let you know how that goes. I haven't actually created any users, yet, so there may be hidden problems in there as well, but I don't expect any.
