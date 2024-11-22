From: "dfrazao" <dfrazao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualisation.docker.rootless.daemon.settings is not working
Date: Fri, 22 Nov 2024 15:35:30 +0000
Message-ID: <258141.c2494039918@nixpkgs.nixlore.dev>
In-Reply-To: <258141@nixpkgs.nixlore.dev>
References: <258141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258141#issuecomment-2494039918
X-GitHub-Login: dfrazao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having this exact same issue. 
This is my docker config:
```
  # Docker
  virtualisation = {
    docker = {
      enable = true;
      autoPrune = {
        enable = true;
        dates = "weekly";
      };
      rootless = {
        enable = true;
        setSocketVariable = true;
        daemon.settings = {
          ipv6 = false;
          hosts = [
            "unix:///run/user/1000/docker.sock"
            "tcp://0.0.0.0:2375"
          ];
        };
      };
    };
  };
```

but the daemon just returns an empty object.

@jtara1 do you have any advice?
