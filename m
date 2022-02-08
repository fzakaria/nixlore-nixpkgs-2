From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] chrome-remote-desktop: init at unstable-2022-02-03
Date: Tue, 08 Feb 2022 21:20:29 +0000
Message-ID: <157962.c1033072819@nixpkgs.nixlore.dev>
In-Reply-To: <157962@nixpkgs.nixlore.dev>
References: <157962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157962#issuecomment-1033072819
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for your work!
I tried the PR but I get this issue:
```
systemctl status chrome-remote-desktop@paulg.service
× chrome-remote-desktop@paulg.service - Chrome Remote Desktop instance for paulg
     Loaded: loaded (/etc/systemd/system/chrome-remote-desktop@paulg.service; enabled; vendor preset: enabled)
     Active: failed (Result: exit-code) since Tue 2022-02-08 22:14:08 CET; 2min 11s ago
    Process: 55099 ExecStart=/nix/store/y1bvyjldk1z6ra66bg3xsdskb3sylcz7-chrome-remote-desktop-unstable-2022-02-03/opt/google/chrome-remote-desktop/chrome-remote-desktop --start --new-session (code=exited, statu>
   Main PID: 55099 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
        CPU: 913ms

Feb 08 22:14:07 MacBookPaul systemd[1]: Started Chrome Remote Desktop instance for paulg.
Feb 08 22:14:07 MacBookPaul systemd[55099]: pam_unix(chrome-remote-desktop:session): session opened for user paulg(uid=1000) by (uid=0)
Feb 08 22:14:08 MacBookPaul chrome-remote-desktop[55099]: 2022-02-08 22:14:08,486:WARNING:WARNING: This system uses GDM. Some GDM versions have a bug that prevents local login while Chrome Remote Desktop is runn>
Feb 08 22:14:08 MacBookPaul chrome-remote-desktop[55099]: Failed to load config: [Errno 2] No such file or directory: '/home/paulg/.config/chrome-remote-desktop/host#5ad3bb63a810807084bf8809c1f70b2d.json'
Feb 08 22:14:08 MacBookPaul chrome-remote-desktop[55099]: 2022-02-08 22:14:08,486:INFO:Cleanup.
Feb 08 22:14:08 MacBookPaul chrome-remote-desktop[55099]: WARNING: This system uses GDM. Some GDM versions have a bug that prevents local login while Chrome Remote Desktop is running. If you run into this issue,>
Feb 08 22:14:08 MacBookPaul systemd[1]: chrome-remote-desktop@paulg.service: Main process exited, code=exited, status=1/FAILURE
Feb 08 22:14:08 MacBookPaul systemd[55100]: pam_unix(chrome-remote-desktop:session): session closed for user paulg
Feb 08 22:14:08 MacBookPaul systemd[1]: chrome-remote-desktop@paulg.service: Failed with result 'exit-code'.
```

I created `~/.config/chrome-remote-desktop` manually but it doesn't change anything.
