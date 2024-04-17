From: "V3ntus" <V3ntus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wazuh-agent
Date: Wed, 17 Apr 2024 18:09:15 +0000
Message-ID: <230623.c2061914441@nixpkgs.nixlore.dev>
In-Reply-To: <230623@nixpkgs.nixlore.dev>
References: <230623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230623#issuecomment-2061914441
X-GitHub-Login: V3ntus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Options should be pretty simple. Right now we have:
```nix
options = {
  services.wazuh = {
    agent = {
      enable = mkEnableOption "Wazuh agent";

      # TODO: mkOption -> XML for ossec.conf
    };
  };
};
```
The hurdle is interpolating the options into the XML format `ossec.conf` but as Neal was saying, probably just easiest to have a copy of the sample config in the `nixpkgs` repo next to the module and substitute/interpolate accordingly.
