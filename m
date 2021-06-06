From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME renew fails if there is a local DNS server configured as the system resolver
Date: Sun, 06 Jun 2021 21:20:01 +0000
Message-ID: <106862.c855464763@nixpkgs.nixlore.dev>
In-Reply-To: <106862@nixpkgs.nixlore.dev>
References: <106862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106862#issuecomment-855464763
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This works because all cert renewals already depend on `acme-fixperms.service`
> 
> @m1cr0man Is that still the case? I just got this problem and see:

It is still a dependency of all renewals, as shown by `systemctl list-dependencies`:
```bash
acme-m1cr0man.com.service
....
● ├─acme-fixperms.service
```
However @mweinelt [was right](https://github.com/NixOS/nixpkgs/issues/106862#issuecomment-749647796) in that what I suggested doesn't work. acme-fixperms.service is a one shot with RemainAfterExit set to true. If you make a config change that restarts your DNS server and trigger a renewal like in your example, it won't trigger acme-fixperms so it won't wait for the DNS service. You would need to add the dependencies to each renewal service instead.
