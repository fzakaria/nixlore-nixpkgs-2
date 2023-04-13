From: "utkarshgupta137" <utkarshgupta137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdgpu: black screen after resume from suspend
Date: Thu, 13 Apr 2023 14:57:18 +0000
Message-ID: <223690.c1507122639@nixpkgs.nixlore.dev>
In-Reply-To: <223690@nixpkgs.nixlore.dev>
References: <223690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223690#issuecomment-1507122639
X-GitHub-Login: utkarshgupta137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have a similar issue, which might be related: My laptop with Ryzen 6800H & RX 6850M XT fails to suspend. After I run `systemctl suspend` or `sudo systemctl suspend`, my laptop screen goes blank after 0.5 seconds, then it wakes up automatically after 5 seconds & then it goes blank again after 5 seconds. But it still doesn't enter suspend (the power button & other LEDs remain solid instead of blinking). Curiously, `sudo pm-suspend` works without any issues. Even more curiously, `PM_DEBUG=true sudo pm-suspend` has the same behavior as `systemctl suspend`.
> Here is the dmesg output for `systemctl suspend`
> Here is the dmesg output for `sudo pm-suspend`

My issue was related to `deep` sleep in `/sys/power/mem_sleep`. My laptop didn't have `deep` sleep option by default, but I was able to enable it using UMAF. Disabling it again solved the problem.
