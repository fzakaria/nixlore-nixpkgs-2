From: "marmolak" <marmolak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OctoPrint: Restoring from backup not working
Date: Mon, 13 Nov 2023 20:41:36 +0000
Message-ID: <116473.c1809067667@nixpkgs.nixlore.dev>
In-Reply-To: <116473@nixpkgs.nixlore.dev>
References: <116473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116473#issuecomment-1809067667
X-GitHub-Login: marmolak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi. I fixed this issue with workarond:
```
  services.octoprint = {
    ...
    # FIX: allow restore from backup.
    # Octoprint want's to rename octoprint directory to octoprint.bck in /var/lib but without luck.
    stateDir = "/var/lib/octoprint-root/octoprint";
  };

  # Part of FIX for octoprint (more in services.octoprint.
  systemd.tmpfiles.rules = [
    "d /var/lib/octoprint-root/ 0770 octoprint octoprint -"
    "d /var/lib/octoprint-root/octoprint 0770 octoprint octoprint -"
  ];
```

I'm not sure if this is right way how to do it, but it works for me.
