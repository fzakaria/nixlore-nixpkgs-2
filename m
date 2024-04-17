From: "V3ntus" <V3ntus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wazuh-agent
Date: Wed, 17 Apr 2024 04:48:37 +0000
Message-ID: <230623.c2060341045@nixpkgs.nixlore.dev>
In-Reply-To: <230623@nixpkgs.nixlore.dev>
References: <230623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230623#issuecomment-2060341045
X-GitHub-Login: V3ntus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got systemd to start `wazuh-control` by adding busybox to the path. https://github.com/V3ntus/nixpkgs/blob/1c730ec82af54d22824077448a246916ce18a70d/nixos/modules/services/security/wazuh-agent.nix#L35-L37

systemd says `wazuh-execd` did not start:
https://github.com/NixOS/nixpkgs/assets/29584664/44d05a49-e068-4e43-89b7-341c0b215aa8

It technically did though, but I'm assuming it's timed out due to the default config pointing to localhost (?). (I'm aware the PID differs in the below snippet, but it would match the journal log)
```shell
# ps aux | grep wazuh-execd
root        1989  0.0  0.0  23812  2804 ?        Sl   Apr09   0:30 /var/ossec/bin/wazuh-execd
```
I guess all that's left is writing the configuration from the module
