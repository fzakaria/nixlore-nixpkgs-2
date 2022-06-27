From: "denbeigh2000" <denbeigh2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noisetorch: 0.12.0 -> 0.12.2
Date: Mon, 27 Jun 2022 23:54:05 +0000
Message-ID: <179088.c1168047398@nixpkgs.nixlore.dev>
In-Reply-To: <179088@nixpkgs.nixlore.dev>
References: <179088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179088#issuecomment-1168047398
X-GitHub-Login: denbeigh2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> Couldn't fetch latest release Get "https://api.github.com/repos/noisetorch/NoiseTorch/releases/latest": context deadline exceeded (Client.Timeout exceeded while awaiting headers)
> ```
> 
> Can we disable the update mechanism? We couldn't use it either way.

https://github.com/noisetorch/NoiseTorch/blob/f204182782995ed01753b765fec861ee857e9220/main.go#L69-L71

We could, by potentially overriding `XDG_CONFIG_DIR` with a wrapper script and pointing it to a generated config in the nix store. Feels like a step too far, though, because that'd mean nobody could use custom configuration.

I'm personally just going to put a `.config/noisetorch/config.toml` on my systems with updates disabled.
