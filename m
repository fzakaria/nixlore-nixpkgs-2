From: "mtoohey31" <mtoohey31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pywalfox: init at 2.7.4
Date: Wed, 16 Nov 2022 02:51:49 +0000
Message-ID: <199805.c1316224567@nixpkgs.nixlore.dev>
In-Reply-To: <199805@nixpkgs.nixlore.dev>
References: <199805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199805#issuecomment-1316224567
X-GitHub-Login: mtoohey31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I build this on `x86_64-linux` then run `pywalfox install` as the [upstream installation instructions](https://github.com/Frewacom/pywalfox#-installation) suggest, I get:

```console
Successfully removed manifest at: /home/XXX/.mozilla/native-messaging-hosts/pywalfox.json
Copied manifest to: /home/XXX/.mozilla/native-messaging-hosts/pywalfox.json
Set daemon executable path to: /nix/store/xnlc4xgzm327v1fp4na4a6mmwpiqh929-python3.10-pywalfox-2.7.4/lib/python3.10/site-packages/pywalfox/bin/main.sh
Failed to set executable permissions on: /nix/store/xnlc4xgzm327v1fp4na4a6mmwpiqh929-python3.10-pywalfox-2.7.4/lib/python3.10/site-packages/pywalfox/bin/main.sh
	[Errno 30] Read-only file system: '/nix/store/xnlc4xgzm327v1fp4na4a6mmwpiqh929-python3.10-pywalfox-2.7.4/lib/python3.10/site-packages/pywalfox/bin/main.sh'

Try setting the permissions manually using: chmod +x
```

Is running `pywalfox install` still correct when `pywalfox` itself has been installed through Nix? If so, I think we may want to add a patch that removes the calls to `set_executable_permissions`, because it looks like `main.sh` is already executable.
