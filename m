From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: non-invasive fix for permanent disconnects on unstable network (e.g. laptops) from dyndns endpoints
Date: Thu, 28 Oct 2021 17:59:26 +0000
Message-ID: <140890.c954074218@nixpkgs.nixlore.dev>
In-Reply-To: <140890@nixpkgs.nixlore.dev>
References: <140890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140890#issuecomment-954074218
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your work.

I also have this issue. Say wireguard is set on your laptop, `wireguard-{interface}-peer-{publickey}-refresh.service` will become `dead` if your laptop lose network connection (e.g. switch to a new wifi) or your laptop doesn't connect to the network before `wireguard-{interface}-peer-{publickey}-refresh.service` starts. The latter case is possible if you don't set a connection available for all users in NetworkManager, in which case `network-online.target` will be reached before a connection is established.

> wireguard won't retry despite WG_ENDPOINT_RESOLUTION_RETRIES=infinity. Ideally, dns would probably never report a permanent error for an existing name, but unfortunately this does happen (maybe especially with dynamic dns?)

According to the [code](https://github.com/WireGuard/wireguard-tools/blob/b906ecb614d93a69ef78c67bfd240554fbc95270/src/config.c#L255), wireguard won't retry if it gets the `EAI_NONAME` error ( the corresponding error message is "Name or service not known" ), which will appear when the network connection is lose and is considered as a permanent error instead of a transient one.

Adding retry in the systemd unit does fix this issue. I do not known if there is a better way, like only retrying when the network is back online.
