From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Protonvpn 3.11.1 couldn't find acceptable executables for nmcli
Date: Sun, 29 May 2022 00:05:23 +0000
Message-ID: <172831.c1140346422@nixpkgs.nixlore.dev>
In-Reply-To: <172831@nixpkgs.nixlore.dev>
References: <172831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172831#issuecomment-1140346422
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This one I am not able to replicate, unfortunately:

```
> PATH= ./result/bin/protonvpn-cli c
Setting up ProtonVPN.
Connecting to ProtonVPN on US-FREE#11 with UDP.

Successfully connected to ProtonVPN.

> PATH= ./result/bin/protonvpn-cli config -d
Are you sure you want to restore to default configurations? [y/N]: y
Restoring default ProtonVPN configurations...

Configurations were successfully reset to default values.
```

I am throwing my guesses in that the issue might be the same, but unfortunately I have no clues of what could be done to solve it, as NetworkManager is already on the `nativeBuildInputs`. My recommendation would be using `protonvpn-cli-2`, which uses OpenVPN instead of NetworkManager.
