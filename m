From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/opendkim: systemd sandbox
Date: Sat, 08 Aug 2020 21:47:21 +0000
Message-ID: <93314.c670977307@nixpkgs.nixlore.dev>
In-Reply-To: <93314@nixpkgs.nixlore.dev>
References: <93314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93314#issuecomment-670977307
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CC @nlewo : this breaks simple nixos mailserver, because it uses PreStart to generate the key apparently.

relevant log:
```
server # 2020-08-08T21:37:56.922138+00:00 server systemd[1]: Starting OpenDKIM signing and verification daemon...
server # [   19.490661] systemd[1]: Starting OpenDKIM signing and verification daemon...
server # [   20.799512] opendkim-pre-start2020-08-08T21:37:58.233772+00:00 server opendkim-pre-start[866]: .opendkim-genkey-wrapped: openssl exited with status %d
server # [866]: .opendkim-genkey-wrapped: openssl exited with status %d
server # 2020-08-08T21:37:58.243123+00:00 server opendkim-pre-start[866]: 1
server # [   20.810270] opendkim-pre-start[866]: 1
server # 2020-08-08T21:37:58.256087+00:00 server systemd[1]: opendkim.service: Control process exited, code=exited, status=1/FAILURE
server # [   20.823766] systemd[1]: opendkim.service: Control process exited, code=exited, status=1/FAILURE
server # 2020-08-08T21:37:58.261531+00:00 server systemd[1]: opendkim.service: Failed with result 'exit-code'.
server # [   20.835354] systemd[1]: opendkim.service: Failed with result 'exit-code'.
server # 2020-08-08T21:37:58.272523+00:00 server systemd[1]: Failed to start OpenDKIM signing and verification daemon.
server # [   20.846334] systemd[1]: Failed to start OpenDKIM signing and verification daemon.
```
