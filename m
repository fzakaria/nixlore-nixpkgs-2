From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OctoPrint: Restoring from backup not working
Date: Sun, 08 Jan 2023 11:50:34 +0000
Message-ID: <116473.c1374816577@nixpkgs.nixlore.dev>
In-Reply-To: <116473@nixpkgs.nixlore.dev>
References: <116473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116473#issuecomment-1374816577
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this can be fixed with:
```
      systemd.tmpfiles.rules = [
        "d '${cfg.stateDir}' - ${cfg.user} ${cfg.group} - -"
      ];
```
Since I am no longer using octoprint i did not test it.
