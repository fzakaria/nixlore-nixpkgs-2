From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/auto-upgrade: add persistent option
Date: Wed, 30 Dec 2020 15:41:39 +0000
Message-ID: <107957.r560098267@nixpkgs.nixlore.dev>
In-Reply-To: <107957@nixpkgs.nixlore.dev>
References: <107957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107957#pullrequestreview-560098267
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the `systemd.services.nixos-upgrade` needs to be altered too to include `after = [ "network-online.target" ];` (and maybe `"network.target"` too? I am not sure if only `"network-online.target"` is sufficient), otherwise the service will fail during restart because of the lack of network access.
