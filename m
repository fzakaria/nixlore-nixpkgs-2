From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iwd needs restart after suspending
Date: Mon, 15 Aug 2022 11:34:24 +0000
Message-ID: <186274.c1214912911@nixpkgs.nixlore.dev>
In-Reply-To: <186274@nixpkgs.nixlore.dev>
References: <186274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186274#issuecomment-1214912911
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know how iwd works, but wpa_supplicant needs to be restarted.
In NixOS this is simply
```
# Restart wpa_supplicant after resuming from sleep
powerManagement.resumeCommands = "${systemctl} try-restart wpa_supplicant";
```
