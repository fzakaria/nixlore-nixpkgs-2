From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networkd-dispatcher: add rules option
Date: Tue, 07 Mar 2023 15:53:38 +0000
Message-ID: <218633.c1458407648@nixpkgs.nixlore.dev>
In-Reply-To: <218633@nixpkgs.nixlore.dev>
References: <218633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218633#issuecomment-1458407648
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @apfelkuchen6 for the feedback :) I agree that we could move everything to the Nix store since networkd-dispatcher itself doesn't need a writeable state directory. I will update the PR accordingly.
Meanwhile I added the posibility to configure several states and renamed the option to `onState`
```
services.networkd-dispatcher = {
  enable = true;
  rules = {
    "restart-tor" = {
      onState = ["routable" "off"];
      script = ''
        #!${pkgs.runtimeShell}
        echo "Restarting Tor ..."
        systemctl restart tor
        exit 0
      '';
    };
  };
};
```
