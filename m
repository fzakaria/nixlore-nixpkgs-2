From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iwifi error causing `systemd-journald` to log heavily on NixOS
Date: Sat, 11 Jul 2020 09:49:48 +0000
Message-ID: <92737.c657028740@nixpkgs.nixlore.dev>
In-Reply-To: <92737@nixpkgs.nixlore.dev>
References: <92737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92737#issuecomment-657028740
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I have thought that the drivers are shipped with the kernel in Linux. Is that right?

Yes - there's also firmware, in a separate package, but usually multiple versions are shipped, and the kernel driver chooses an appropriate version.

This is really a kernel regression. Please check if it has been fixed somewhere between 5.4.49 and the latest upstream kernel (5.7.8, or even master), and if not, get in touch with kernel people.

You now explicitly selected an older kernel, which might work for some time, until it gets EOL and removed.

I'll close this issue, as it's not a NixOS issue, but a kernel driver regression.
