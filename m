From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/spamassassin: Avoid network dependency on boot
Date: Tue, 05 Jan 2021 15:43:36 +0000
Message-ID: <103902.c754716503@nixpkgs.nixlore.dev>
In-Reply-To: <103902@nixpkgs.nixlore.dev>
References: <103902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103902#issuecomment-754716503
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> @alyssais That's a good point. I think I made it work, PTAL. For spamd
>> itself I did not see how you'd properly run it as non-root, though, so
>> the systemd bits do escalation to root for starting and reloading but
>> need to be set to user/group=spamd to ensure proper permissions on the
>> state directory. I tested that initial startup and updates worked fine
>> and did reload spamd without hanging.
>
> I was able to get it to work, but only if I gave it CAP_NET_BIND_SERVICE
> so it could bind to port 783.  But I don't think it would be better than
> what we have here, because with that approach spamd would be able to
> bind to a low port at any time, whereas currently it can't do that after
> priveleges have been dropped.  Ideally, of course, spamd would support
> socket activation, but that is not the world we live in at the moment.

<https://github.com/systemd/systemd/pull/17655> would solve this, so we
might be able to revisit this in the future even if SpamAssassin doesn't
implement socket activation.
