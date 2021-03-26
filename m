From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PAM authentication for nginx not working on NixOS
Date: Fri, 26 Mar 2021 11:55:33 +0000
Message-ID: <117578.c808158304@nixpkgs.nixlore.dev>
In-Reply-To: <117578@nixpkgs.nixlore.dev>
References: <117578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117578#issuecomment-808158304
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know about the security implications and whether there is a better solution. So, I'm not closing this issue now.

The security implications of such changes is that you would be running `nginx` the exact same way everyone else ran (and still runs)  `nginx` for **years** before `systemd` came along, or today on any OS/distro which doesn't have `systemd`.

`systemd` hardening is a very nice additional layer of security, but keep the word "additional" in mind here. Plenty of BSD servers happily running `nginx` without `systemd` hardening, so feel free to disable those options on your own server(s) if PAM helps you out. We might want to consider adding some functionality configure `nginx` to use PAM automatically and disable those additional hardening flags too... or maybe just a wiki article. :man_shrugging:
