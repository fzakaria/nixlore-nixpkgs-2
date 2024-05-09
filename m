From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: data corruption on ordinary system shutdown
Date: Thu, 09 May 2024 02:56:18 +0000
Message-ID: <255783.c2101842438@nixpkgs.nixlore.dev>
In-Reply-To: <255783@nixpkgs.nixlore.dev>
References: <255783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255783#issuecomment-2101842438
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that `k3s-killall.sh` script is available, it is possible to trigger it on shutdown. I'm considering this possible solution:

```
  systemd.services.killall-k3s = {
    # "killall-k3s" is used as service name, because naming `k3s-*` introduces a loop at `k3s-killall.sh`, delaying shutdown.
    description = "Executes k3s-killall.sh on shutdown";
    wantedBy = [ "multi-user.target" ];
    serviceConfig = {
      Type = "oneshot";
      User = "root";
      # RemainAfterExit=true is required when ExecStart is missing because systemd won't
      # attempt to run ExecStop if it thinks that the service is not running.
      # RemainAfterExit=true causes systemd to believe that the service is running,
      # thereby causing it to run ExecStop at shutdown.
      RemainAfterExit = "yes";
      Restart = "no";
      # Shutdown order is the reverse of startup order. Hence the script has to be placed in ExecStop.
      ExecStop = "${pkgs.k3s}/bin/k3s-killall.sh";
    };
  };
```

@KyleSanderson Can you test if this solves the data corruption problem you mentioned?

If it fixes problem we could add this to the K3s module. Thoughts?

Am I missing something?

Update: This solution isn't ideal because it is not doing graceful shutdown. I'm only keeping it here for the script of shutdown.
