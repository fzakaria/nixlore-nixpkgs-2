From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btcpayserver: 1.3.7 -> 1.4.3
Date: Tue, 01 Feb 2022 16:02:31 +0000
Message-ID: <157707.c1027005345@nixpkgs.nixlore.dev>
In-Reply-To: <157707@nixpkgs.nixlore.dev>
References: <157707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157707#issuecomment-1027005345
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The VM test fails for the initial version and for the latest fixup, because the `btcpayserver` service exits (with status 0) right after starting.

Manual repro inside a nix-bitcoin system:
```
runuser -u btcpayserver -- /nix/store/dngc8vx42wq1qi7y002ifxz026cvx7n7-btcpayserver-1.4.2/bin/btcpayserver --conf='/var/lib/btcpayserver/settings.config' --datadir='/var/lib/btcpayserver'
## Output
info: Configuration:  Data Directory: /var/lib/btcpayserver
info: Configuration:  Configuration File: /var/lib/btcpayserver/settings.config
info: Configuration:  Network: Mainnet
info: BTCPayServer.Plugins.PluginManager: Loading plugins from /var/lib/btcpayserver/.btcpayserver/Plugins
info: BTCPayServer.Plugins.PluginManager: Adding and executing plugin BTCPayServer - 1.4.2.0
info: BTCPayServer.Plugins.PluginManager: Adding and executing plugin BTCPayServer.Plugins.Shopify - 1.4.2.0
# Exit with status 0 here
```
