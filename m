From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreddit: 0.22.7 -> 0.22.9
Date: Sat, 28 May 2022 09:40:35 +0000
Message-ID: <173843.r988447526@nixpkgs.nixlore.dev>
In-Reply-To: <173843@nixpkgs.nixlore.dev>
References: <173843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173843#pullrequestreview-988447526
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

As we have more context than upstream, we could add the following systemd options:
```nix
CapabilityBoundingSet = if (cfg.port < 1024) then [ "CAP_NET_BIND_SERVICE" ] else [ "" ];

# A private user cannot have process capabilities on the host's user
# namespace and thus CAP_NET_BIND_SERVICE has no effect.
PrivateUsers = (cfg.port >= 1024);
```

Reviewed-by: erdnaxe <erdnaxe@users.noreply.github.com>
