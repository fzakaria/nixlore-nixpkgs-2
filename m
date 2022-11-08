From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Tue, 08 Nov 2022 20:34:35 +0000
Message-ID: <192285.c1307794111@nixpkgs.nixlore.dev>
In-Reply-To: <192285@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#issuecomment-1307794111
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Akkoma may not unlink its listening socket by itself. Removing it during service shutdown helps:
> 
> @illdefined Sorry for the drive-by comment, but can't you rely on systemd removing the whole `RuntimeDirectory` after the service si stopped?

The `RuntimeDirectory` is set up by the `akkoma-config` service. It would be possible to have it removed by the main `akkoma` service, but then the configuration file would have to be regenerated every time the service is restarted.

Considering that I only split up the services to enable better separation of privileges – the configuration script requires access to secret files likely outside of the main service’s mount namespace – and that it does not take a lot of time, that should be acceptable. Or I could just place the generated config into `CacheDirectory`.

But as the socket does not necessarily need to reside in `RuntimeDirectory` and will impair service restart if not unlinked, I still think that using `ExecStopPost` is reasonable.
