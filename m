From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] homeassistant: 0.111.4 -> 0.112.3
Date: Thu, 02 Jul 2020 04:28:49 +0000
Message-ID: <91958.c652774331@nixpkgs.nixlore.dev>
In-Reply-To: <91958@nixpkgs.nixlore.dev>
References: <91958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91958#issuecomment-652774331
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This broke denonavr integration for me. The log has this, which is surprising since `defusedxml` is already in nixpkgs, so I assumed `update.sh` would've pulled it in. I only just started looking though (and I don't necessarily expect my issue to block this PR, just wanted to give initial feedback.)
> 
> error: https://gist.github.com/colemickens/e814a6e78d29dc487336c242c9b59418

- denonavr
  - requires `"denonavr==0.9.3"` `"getmac==0.8.2"`

Does not depend on any other component, so the update script won't find defusedxml, which is a requirement in the `ssdp`, `ohmconnect`, `namecheapdns` and `ihc` components.

The denonavr manifest declares some ssdp values, but does not depend on ssdp. This could in fact be an upstream bug.

https://github.com/home-assistant/core/blob/dev/homeassistant/components/denonavr/manifest.json
