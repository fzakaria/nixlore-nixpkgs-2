From: "zwhitchcox" <zwhitchcox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xorg-server fails to start on 22.05: "no screens found"
Date: Fri, 09 Sep 2022 04:30:35 +0000
Message-ID: <177775.c1241486551@nixpkgs.nixlore.dev>
In-Reply-To: <177775@nixpkgs.nixlore.dev>
References: <177775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177775#issuecomment-1241486551
X-GitHub-Login: zwhitchcox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was actually able to get this to work through the tty

```
# add read/write permission to /dev/fb0
sudo chmod ugo+rw /dev/fb0

# restart display manager
systemctl restart display-manager

# kill the gdm process
sudo kill $(ps aux | grep gdm | awk '{print $2}')
```

and my desktop login screen showed up.

I'm not sure exactly what the problem is or how to fix it in the source code, but that's what I did. Not sure if it's related to the problem above either, I think probably not, because it's a different error.
