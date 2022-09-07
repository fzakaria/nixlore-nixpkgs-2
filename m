From: "cizra" <cizra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak apps can't launch the default browser
Date: Wed, 07 Sep 2022 04:56:50 +0000
Message-ID: <189851.c1238907955@nixpkgs.nixlore.dev>
In-Reply-To: <189851@nixpkgs.nixlore.dev>
References: <189851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189851#issuecomment-1238907955
X-GitHub-Login: cizra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running
```
systemctl --user import-environment PATH
```
fixes the PATH for any new processes. Restarting the affected services makes it work.

As per https://discourse.nixos.org/t/systemd-user-units-and-no-such-path/8399/2
```
{
  systemd.user.extraConfig = ''
    DefaultEnvironment="PATH=/run/current-system/sw/bin"
  '';
}
```
... also fixes the issue.
How can we fix it for other users? Perhaps document in manual, if nothing else?
