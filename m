From: "jamesluke" <jamesluke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Swaylock not getting through pam check, when installed through home-manager
Date: Sun, 06 Feb 2022 12:17:26 +0000
Message-ID: <158025.c1030821206@nixpkgs.nixlore.dev>
In-Reply-To: <158025@nixpkgs.nixlore.dev>
References: <158025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158025#issuecomment-1030821206
X-GitHub-Login: jamesluke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I may be betraying my lack of knowledge about PAM, but is this down to running the wrong `unix_chkpwd` binary?

Ran `strace -f --trace=execve swaylock -d`, entered my password, then waited (for an oddly long time) for verification to fail. Output includes the line:
```
[pid  1850] execve("/nix/store/g55rkqdbnq1rfmfcg2ldp29m55answ31-linux-pam-1.5.1/sbin/unix_chkpwd", ["/nix/store/g55rkqdbnq1rfmfcg2ldp"..., "<username removed>", "nonull"], 0x7f8803159040 /* 0 vars */) = 0
```
Shouldn't the path argument to `execve()` be the setuid wrapper at `"/run/wrappers/wrappers.xxxxxxxxxx/unix_chkpwd"`, rather than the non-setuid binary in `/nix/store`?
