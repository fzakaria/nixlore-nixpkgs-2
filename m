From: "goebeler" <goebeler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mail (GNU Mailutils) can't send messages from systemd service via Postfix as local MTA
Date: Wed, 17 Jan 2024 10:08:32 +0000
Message-ID: <90248.c1895488234@nixpkgs.nixlore.dev>
In-Reply-To: <90248@nixpkgs.nixlore.dev>
References: <90248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90248#issuecomment-1895488234
X-GitHub-Login: goebeler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know this is old but I have just had the same Problem, google led me here and the solution was a little different, so I thought I'd share what helped in my case:

In my case, the service in question (borgmatic backup) had the following capability limitations set in its unit:

`CapabilityBoundingSet=CAP_DAC_READ_SEARCH CAP_NET_RAW`

which, as far as I understand, did not allow the process to create files on disc at all. So if that's the case add the required capabilties or comment that line, which might have security implications.
