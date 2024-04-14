From: "nealfennimore" <nealfennimore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wazuh-agent
Date: Sun, 14 Apr 2024 03:41:28 +0000
Message-ID: <230623.c2053886417@nixpkgs.nixlore.dev>
In-Reply-To: <230623@nixpkgs.nixlore.dev>
References: <230623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230623#issuecomment-2053886417
X-GitHub-Login: nealfennimore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another path to take would just be `sed` and replacing the default entries (required/essentials for the agent to function and register). Thoughts?
>
> Sample, default `ossec.conf` agent config: https://github.com/wazuh/wazuh/blob/master/etc/ossec-agent.conf

You might want to use [pkgs.writeText](https://ryantm.github.io/nixpkgs/builders/trivial-builders/#trivial-builder-writeText) and interpolate the config as a string. That should make it easier to append to later
```nix
let
  ipAddr = "127.0.0.1";
  ossecConf = pkgs.writeText "ossec.conf" ''
    <ossec_config>
      <client>
        <server>
          <address>${ipAddr}</address>
        </server>
        <config-profile>debian, debian8</config-profile>
        <crypto_method>aes</crypto_method>
      </client>
    </ossec_config>
  '';
```
