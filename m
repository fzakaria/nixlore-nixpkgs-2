From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: allow passing --log-format
Date: Sun, 14 May 2023 10:19:19 +0000
Message-ID: <231683.c1546863920@nixpkgs.nixlore.dev>
In-Reply-To: <231683@nixpkgs.nixlore.dev>
References: <231683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231683#issuecomment-1546863920
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One thing I notice is that `--log-format` is only known by `nix3` cli.

I can't reproduce that:
```
➜ nix-build -A hello --log-format internal-json                  
@nix {"action":"start","id":9579568071442432,"level":6,"text":"querying info about missing paths","type":0}
@nix {"action":"stop","id":9579568071442432}
@nix {"action":"start","id":9579568071442433,"level":0,"text":"","type":102}
@nix {"action":"start","id":9579568071442434,"level":0,"text":"","type":104}
@nix {"action":"start","id":9579568071442435,"level":0,"text":"","type":103}
@nix {"action":"result","fields":[0,1,0,0],"id":9579568071442434,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":9579568071442435,"type":105}
@nix {"action":"result","fields":[101,0],"id":9579568071442433,"type":106}
@nix {"action":"result","fields":[100,0],"id":9579568071442433,"type":106}
@nix {"action":"start","id":9579568071442436,"level":6,"text":"querying info about missing paths","type":0}
@nix {"action":"stop","id":9579568071442436}
@nix {"action":"result","fields":[0,0,0,0],"id":9579568071442434,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":9579568071442435,"type":105}
@nix {"action":"result","fields":[101,0],"id":9579568071442433,"type":106}
@nix {"action":"result","fields":[100,0],"id":9579568071442433,"type":106}
@nix {"action":"stop","id":9579568071442435}
@nix {"action":"stop","id":9579568071442434}
@nix {"action":"stop","id":9579568071442433}
/nix/store/phbfakv2rij3zwp1an9pvvr7qhnxiy2y-hello-2.12.1
```
