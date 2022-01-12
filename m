From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support pluggable ethernet devices (avoid "Timed out while waiting for device")
Date: Wed, 12 Jan 2022 15:26:52 +0000
Message-ID: <154737.c1011160667@nixpkgs.nixlore.dev>
In-Reply-To: <154737@nixpkgs.nixlore.dev>
References: <154737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154737#issuecomment-1011160667
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, thank you. Yes, I think we could define an option `interfaces.<name>.neededForBoot`, like the one for disks, and
do something like:
```
bindsTo = optional i.neededForBoot (deviceDependency i.name);
```
