From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/*: add some restart fields
Date: Wed, 10 Nov 2021 20:17:01 +0000
Message-ID: <145246.c965711171@nixpkgs.nixlore.dev>
In-Reply-To: <145246@nixpkgs.nixlore.dev>
References: <145246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145246#issuecomment-965711171
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should they?

Yes, logging into a server only to realize that a ``systemctl start X`` would have solved the problem is not a good use of time.
Also for example my local nix-daemon sometimes just dies for no reason which should improve with this.

> I think discussions are required before merge here.

I don't think this needs a big discussion and I even think we should even make this the default for every service.

To quote the systemd.service manpage:

```
Setting this to on-failure is the recommended choice for long-running services, in order to increase reliability by attempting automatic recovery from errors. For services that shall be able to
terminate on their own choice (and avoid immediate restarting), on-abnormal is an alternative choice.
```

All the services above are long running services which should be reliable available even if the crash or get killed once.
