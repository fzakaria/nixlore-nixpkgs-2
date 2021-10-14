From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unifi: fix unifi ExecStop= being incompatible with systemd
Date: Thu, 14 Oct 2021 00:08:21 +0000
Message-ID: <141547.c942811411@nixpkgs.nixlore.dev>
In-Reply-To: <141547@nixpkgs.nixlore.dev>
References: <141547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141547#issuecomment-942811411
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the upstream service file sets `TimeoutSec = 5min`, should we add that too?

I just rerun it and this time it exited successfully (not considering the Java exception you are also seeing). I guess it makes sense to add the upstream recommendation for `TimeoutSec`. Could you add that?
 
> edit: we didn't add sigterm as a success exit status because while that would squelch the error, it would also continue not "properly" shut down unifi (ie, until the main process actually exits). we haven't notice any problems stemming from this improper shutdown though, so if you like that solution more that's probably an option too

I guess it makes sense as you currently propose it, thanks.
