From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wireguard-networkd: init
Date: Tue, 10 Dec 2024 12:46:43 +0000
Message-ID: <259092.c2531543048@nixpkgs.nixlore.dev>
In-Reply-To: <259092@nixpkgs.nixlore.dev>
References: <259092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259092#issuecomment-2531543048
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be a breaking change for some people. In my case, networkd fails to set up the netdev because the service can't read my root-owned (mode `400`) secret:
```
wg-scrumplex: Failed to read private key from /run/agenix/wireguard.key. Ignoring network device.
```
Edit: I see that this was documented already. But I think the potential for breakage is high as systemd-networkd will fail silently. Maybe `LoadCredential` should be used for `stateVersion < 25.05` to ensure that the secret is readable for existing setups?
