From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-tpm-agent: init at 0.3.1
Date: Wed, 27 Mar 2024 16:35:24 +0000
Message-ID: <249404.c2023237982@nixpkgs.nixlore.dev>
In-Reply-To: <249404@nixpkgs.nixlore.dev>
References: <249404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249404#issuecomment-2023237982
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a simple HM config (easily translated to nixos). I'm actually not going to use this for now because I need to load other keys into the agent and this agent, like yubikey-agent, doesn't support that.

```
home.packages = [ pkgs.ssh-tpm-agent ];
systemd.user.services.ssh-tpm-agent = {
  Unit.PartOf = [ "default.target" ];

  Service = {
    Type = "simple";
    ExecStart = "${lib.getExe pkgs.ssh-tpm-agent} -l %t/ssh-agent";
    RestartSec = 3;
    Restart = "on-abort";
  };

  Install.WantedBy = [ "default.target" ];
};
```
