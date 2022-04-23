From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] chrome-remote-desktop: init at unstable-2022-02-03
Date: Sat, 23 Apr 2022 18:54:42 +0000
Message-ID: <157962.c1107615368@nixpkgs.nixlore.dev>
In-Reply-To: <157962@nixpkgs.nixlore.dev>
References: <157962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157962#issuecomment-1107615368
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried this on my machine and ran into the following error when the systemd service was starting up:
```
systemd[1]: Started Chrome Remote Desktop instance for ggg.
systemd[1020805]: pam_unix(chrome-remote-desktop:session): session opened for user ggg(uid=1000) by (uid=0)
chrome-remote-desktop[1020805]:   File "/nix/store/sjd4yhv1gb37bpy5ggpa7ka1xnxwn29j-chrome-remote-desktop-unstable-2022-02-03/opt/google/chrome-remote-desktop/chrome-remote-desktop", line 528
chrome-remote-desktop[1020805]:     self.launch_desktop_session()
chrome-remote-desktop[1020805]: IndentationError: unexpected indent
systemd[1]: chrome-remote-desktop@ggg.service: Main process exited, code=exited, status=1/FAILURE
systemd[1020822]: pam_unix(chrome-remote-desktop:session): session closed for user ggg
systemd[1]: chrome-remote-desktop@ggg.service: Failed with result 'exit-code'.
```
