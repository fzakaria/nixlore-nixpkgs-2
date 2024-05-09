From: "mxjeff" <mxjeff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mail (GNU Mailutils) can't send messages from systemd service via Postfix as local MTA
Date: Thu, 09 May 2024 08:54:01 +0000
Message-ID: <90248.c2102242078@nixpkgs.nixlore.dev>
In-Reply-To: <90248@nixpkgs.nixlore.dev>
References: <90248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90248#issuecomment-2102242078
X-GitHub-Login: mxjeff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> […]
> In my case, the service in question (borgmatic backup) had the following capability limitations set in its unit:
> 
> `CapabilityBoundingSet=CAP_DAC_READ_SEARCH CAP_NET_RAW`
> 
> which, as far as I understand, did not allow the process to create files on disc at all. So if that's the case add the required capabilties or comment that line, which might have security implications.

Thanks, adding `CAP_DAC_OVERRIDE` to an override conf fragment solve the issue for me with borgmatic :)
