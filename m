From: "c31io" <c31io@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tuxguitar fails to start
Date: Tue, 19 Nov 2024 08:37:02 +0000
Message-ID: <227206.c2485037207@nixpkgs.nixlore.dev>
In-Reply-To: <227206@nixpkgs.nixlore.dev>
References: <227206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227206#issuecomment-2485037207
X-GitHub-Login: c31io
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failed to start on unstable. Error message:
```
which: no java in (/run/wrappers/bin:/home/c31io/.nix-profile/bin:/nix/profile/bin:/home/c31io/.local/state/nix/profile/bin:/etc/profiles/per-user/c31io/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin)
/nix/store/63liy12zpnqrn27ddk9dcv0w0x5c2jcw-tuxguitar-1.6.4/bin/.tuxguitar-wrapped: line 20: -Xmx512m: command not found
```
Program wrapper is breached by a `which java` introduced in version ~1.6.1~1.6.0:
https://github.com/helge17/tuxguitar/blob/1.6.4/desktop/build-scripts/common-resources/common-linux/tuxguitar.sh
