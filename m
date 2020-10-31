From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrony: 3.5.1 -> 4.0
Date: Sat, 31 Oct 2020 00:00:32 +0000
Message-ID: <102185.c719850328@nixpkgs.nixlore.dev>
In-Reply-To: <102185@nixpkgs.nixlore.dev>
References: <102185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102185#issuecomment-719850328
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

chrony seems to work without both patches.

The module will need to be updated for the `nts` keyword. I might do a PR later.

This config file seems to work but I don't see saved key files in `/var/lib/chrony/nts`.
```
server time.cloudflare.com iburst nts

initstepslew 1000 time.cloudflare.com

driftfile /var/lib/chrony/chrony.drift
keyfile /var/lib/chrony/chrony.keys

ntsdumpdir /var/lib/chrony/nts
```

Two helpful commands:
- `sudo chronyc -N sources`
- `sudo chronyc -N authdata`

and a blog post https://fedoramagazine.org/secure-ntp-with-nts/
