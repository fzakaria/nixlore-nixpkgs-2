From: "mtoohey31" <mtoohey31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] asusctl: init at 4.0.6
Date: Thu, 07 Apr 2022 20:41:02 +0000
Message-ID: <147786.c1092181504@nixpkgs.nixlore.dev>
In-Reply-To: <147786@nixpkgs.nixlore.dev>
References: <147786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147786#issuecomment-1092181504
X-GitHub-Login: mtoohey31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, sorry for cluttering up the thread, it seems I misunderstood the way asusctl does profile control. It looks like most of the work is done by power-profiles-daemon, and asusctl just provides an subcommand that does a similar thing to powerprofilectl, which is the usual interface for power-profiles-daemon. So I'm not sure whether it makes sense to include a dependency on power-profiles-daemon here, because while the profile you set doesn't persist between reboots without it, some users might not want that functionality.

For reference, the necessary configuration to get power-profiles-daemon working is:

```nix
  services.power-profiles-daemon.enable = true;
  systemd.services.power-profiles-daemon = {
    enable = true;
    wantedBy = [ "multi-user.target" ];
  };
```

Should we add a setting for the asusctl service that does this, or should we leave it up to the user to configure manually?
