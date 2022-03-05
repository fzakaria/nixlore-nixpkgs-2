From: "FPtje" <FPtje@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot enable bluetooth from KDE settings
Date: Sat, 05 Mar 2022 10:55:59 +0000
Message-ID: <152622.c1059742355@nixpkgs.nixlore.dev>
In-Reply-To: <152622@nixpkgs.nixlore.dev>
References: <152622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152622#issuecomment-1059742355
X-GitHub-Login: FPtje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found myself with the same issue. I don't have `blueman` installed, so I tried to unblock bluetooth with the `rfkill` command:

```bash
~ ❱ rfkill
ID TYPE      DEVICE      SOFT      HARD
 0 bluetooth hci0     blocked unblocked
 1 wlan      phy0   unblocked unblocked
~ ❱ sudo rfkill unblock 0
```

After that I could change the settings in the KDE settings screen. Something seems to persist after reboot as well, because after a reboot I can still enable Bluetooth using the KDE settings screen.
