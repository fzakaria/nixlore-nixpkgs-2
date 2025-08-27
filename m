From: "mushrowan" <mushrowan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Docker Desktop
Date: Wed, 27 Aug 2025 20:32:16 +0000
Message-ID: <228972.c3229659479@nixpkgs.nixlore.dev>
In-Reply-To: <228972@nixpkgs.nixlore.dev>
References: <228972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228972#issuecomment-3229659479
X-GitHub-Login: mushrowan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hiya, here's my repo. the first commit is the previous attempt doing it normally, the second is my current attempts with buildfhsenv. turns out i didn't commit nearly as often as i thought i did so those are the only two commits.
https://github.com/mushrowan/docker-desktop-flake
i've also made a user systemd service in my home-manager to see if that helps anything, but unsurprisingly it doesn't.
```nix
  systemd.user.services.docker-desktop = {
    Unit = {
      Description = "Docker Desktop";
      Requires = ["graphical-session.target"];
      After = ["graphical-session.target"];
    };
    Service = {
      ExecStart = "${docker-desktop}/opt/docker-desktop/bin/com.docker.backend";
      WorkingDirectory = "${docker-desktop}/opt/docker-desktop/";
      Type = "exec";
      TimeoutSec = 60;
    };
    Install = {
      Alias = ["docker-desktop.service"];
      WantedBy = ["graphical-session.target"];
    };
  };

```

forgive the ridiculous package.nix - as you can probably tell this has been a lot of me throwing rubbish at the wall and seeing what sticks. 
the buildfhsenv route is definitely getting slightly further than my previous attempt, so I will probably keep hammering at that for now.
