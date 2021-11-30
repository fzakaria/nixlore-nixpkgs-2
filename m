From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-runner fails to restart after reboot
Date: Tue, 30 Nov 2021 17:46:04 +0000
Message-ID: <148024.c982871320@nixpkgs.nixlore.dev>
In-Reply-To: <148024@nixpkgs.nixlore.dev>
References: <148024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148024#issuecomment-982871320
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for raising this. I guess I ran into this as well already but didn't give it too much thought. Now, after reading systemd.service(5) again, I believe we should prefix `ExecStartPre` with `!` instead of `+`:

> Similar to the "+" character discussed above this permits invoking command lines with elevated privileges. However, unlike "+" the "!" character exclusively alters the effect of User=, Group= and SupplementaryGroups=, i.e. only the stanzas that affect user and group credentials. Note that this setting may be combined with DynamicUser=, in which case a dynamic user/group pair is allocated before the command is invoked, but credential changing is left to the executed process itself.

I'm not sure that's really the issue but it seems like the user/group (`DynamicUser=`) is not always set up when systemd runs `ExecStartPre=`. It appears `!` would make sure they exist. 

I'm going to open a PR. Regardless of fixing this issue (which I hope it does), it makes sense to use `!` instead of `+`.
