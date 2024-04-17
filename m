From: "V3ntus" <V3ntus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wazuh-agent
Date: Wed, 17 Apr 2024 03:58:20 +0000
Message-ID: <230623.c2060299210@nixpkgs.nixlore.dev>
In-Reply-To: <230623@nixpkgs.nixlore.dev>
References: <230623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230623#issuecomment-2060299210
X-GitHub-Login: V3ntus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I debugged the service module a bit, can't figure out why it won't start with systemctl:
https://github.com/NixOS/nixpkgs/assets/29584664/50e381c1-2f4a-4953-9efe-6c3195108682

The `env` is needed, else `awk` isn't found which is required to discover available wazuh daemons. Couldn't start with `/usr/bin/env` either

https://github.com/V3ntus/nixpkgs/blob/a4dff64404c23e9ac5d6c278c5478afe14a7115e/nixos/modules/services/security/wazuh-agent.nix#L54-L56
