From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nVidia Updates
Date: Fri, 17 Dec 2021 06:00:26 +0000
Message-ID: <150978.c996459889@nixpkgs.nixlore.dev>
In-Reply-To: <150978@nixpkgs.nixlore.dev>
References: <150978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150978#issuecomment-996459889
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just seeing a lot of this:
```
       last 10 log lines:
       > tar: ./nvidia-installer.1.gz: Cannot write: No space left on device
       > ./nvidia-settings.desktop
       > tar: ./nvidia-settings.desktop: Cannot write: No space left on device
       > ./mkprecompiled
       > tar: ./mkprecompiled: Cannot write: No space left on device
       > ./libnvidia-encode.so.470.94
       > tar: ./libnvidia-encode.so.470.94: Cannot write: No space left on device
       > ./libGLESv2_nvidia.so.470.94
       > tar: ./libGLESv2_nvidia.so.470.94: Cannot write: No space left on device
       > tar: Exiting with failure status due to previous errors
```

Looks like I was pretty high in ram usage due to the arc, and I usually run all my builds in a tmpfs so I think I ran out of space during this run. Sorry for false negative.
