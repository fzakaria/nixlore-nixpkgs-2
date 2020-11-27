From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tts: init at unstable-2020-06-17
Date: Fri, 27 Nov 2020 17:03:53 +0000
Message-ID: <103851.c734923043@nixpkgs.nixlore.dev>
In-Reply-To: <103851@nixpkgs.nixlore.dev>
References: <103851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103851#issuecomment-734923043
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Much of rhasspy is packaged over Mic92's nur-packages:
https://github.com/Mic92/nur-packages/commits/master

I'm currently running it like so:

```
{ config, pkgs, ... }:
let
  nur = import (builtins.fetchTarball "https://github.com/Mic92/nur-packages/archive/master.tar.gz") {
    inherit pkgs;
  };
in
{
  systemd.services.rhasspy = {
    after = [
      "network.target"
    ];
    wantedBy = [ "multi-user.target" ];
    environment = {
      XDG_RUNTIME_DIR = "/run/user/1000";
    };
    path = with pkgs; [
      picotts
      diffutils
      perl
    ];
    serviceConfig = {
      User = "hexa";
      Group = "users";
      WorkingDirectory = config.users.users.hexa.home;
    };
    script = ''
      ${nur.rhasspy}/bin/rhasspy --profile en | ${pkgs.utillinux}/bin/logger
    '';
  };
}
```

On Fri, Nov 27, 2020 at 08:37:07AM -0800, Nick Hu wrote:
> Perhaps off-topic, but I'd love to see rhasspy packaged - happy to help out too
> 
> -- 
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/103851#issuecomment-734913967
