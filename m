From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Netdata, since v1.41.0, includes a new, non-free version of the dashboard
Date: Wed, 15 Nov 2023 22:43:09 +0000
Message-ID: <256964.c1813383063@nixpkgs.nixlore.dev>
In-Reply-To: <256964@nixpkgs.nixlore.dev>
References: <256964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256964#issuecomment-1813383063
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this the reason netdata can't talk to cloud any more?
> 
> It seems to me that the actions were overzealous. By all means exclude the minified dashboard, but don't remove the open source connector that connects to the netdata cloud?

No it's not. This was done in another PR for maintenance reasons, there's a `netdataCloud` attribute which you can build.

If you want to restore a `netdataCloudButWithoutCloudDashboard`, feel free to do so, but I won't maintain it, `netdata` requires enough attention and coordination with upstream like this ; though we could have a proper NixOS module option "I really need cloud" that ensures that your package has cloud support.
