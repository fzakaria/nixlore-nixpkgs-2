From: "kevinmehall" <kevinmehall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cloud-init module: adopt the settings format
Date: Sun, 14 May 2023 00:52:54 +0000
Message-ID: <229111.c1546779498@nixpkgs.nixlore.dev>
In-Reply-To: <229111@nixpkgs.nixlore.dev>
References: <229111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229111#issuecomment-1546779498
X-GitHub-Login: kevinmehall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding these to my configuration with the new settings mechanism is a workaround for the network issue:
```
services.cloud-init.settings = {
    system_info.network.renderers = ["networkd"];
    system_info.network.activators = ["networkd"];
};
```

Note that the (currently-ignored) defaults only include `renderers` not `activators` -- the latter should maybe be added as a default to make it use `networkd` for DHCP, which might also make https://github.com/NixOS/nixpkgs/pull/226216 unnecessary.
