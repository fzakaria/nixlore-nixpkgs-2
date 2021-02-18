From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smartmontools: drop mailutils dependency by default
Date: Thu, 18 Feb 2021 14:48:22 +0000
Message-ID: <113303.c781394950@nixpkgs.nixlore.dev>
In-Reply-To: <113303@nixpkgs.nixlore.dev>
References: <113303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113303#issuecomment-781394950
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you sure that this is what smartd uses mailutils for? The package provides way more feature than just mail injection.

Yes. After reading the [documentation](https://www.smartmontools.org/browser/trunk/smartmontools/smartd.conf.5.in) and [code](https://github.com/smartmontools/smartmontools/blob/master/smartmontools), I've concluded that smartmontools doesn't use mailutils for any other purpose besides sending emails. In fact, it only uses the `mail(1)` command as the default mailer inside a simple [200 line shell script ](https://github.com/smartmontools/smartmontools/blob/master/smartmontools/smartd_warning.sh.in) and doesn't have any dependency on mailutils in particular.
