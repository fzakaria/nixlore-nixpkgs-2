From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: change systemd network target
Date: Sat, 24 Apr 2021 06:18:16 +0000
Message-ID: <120309.c826042563@nixpkgs.nixlore.dev>
In-Reply-To: <120309@nixpkgs.nixlore.dev>
References: <120309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120309#issuecomment-826042563
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this is a special case rather than the norm it is also fine to do:

```
systemd.services.home-assistant.after = [ ""network-online.target" ];
```

in your own NixOS configuration. 

But it is better to fix the underlying issue because having no network is an expected network condition and hence connectivity cannot be relied on for a system not too fail
