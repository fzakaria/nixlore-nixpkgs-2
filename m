From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OctoPrint: Restoring from backup not working
Date: Mon, 13 Nov 2023 22:45:24 +0000
Message-ID: <116473.c1809254293@nixpkgs.nixlore.dev>
In-Reply-To: <116473@nixpkgs.nixlore.dev>
References: <116473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116473#issuecomment-1809254293
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
>   services.octoprint = {
>     ...
>     # FIX: allow restore from backup.
>     # Octoprint want's to rename octoprint directory to octoprint.bck in /var/lib but without luck.
>     stateDir = "/var/lib/octoprint-root/octoprint";
>   };
> 
>   # Part of FIX for octoprint (more in services.octoprint.
>   systemd.tmpfiles.rules = [
>     "d /var/lib/octoprint-root/ 0770 octoprint octoprint -"
>     "d /var/lib/octoprint-root/octoprint 0770 octoprint octoprint -"
>   ];
> ```

the directions seems right, but I am not sure about the `stateDir` value. Are you sure this is needed?
