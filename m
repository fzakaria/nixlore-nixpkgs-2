From: "drdaeman" <drdaeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: whatsapp-for-linux blank screen when application starts
Date: Fri, 07 Jun 2024 17:50:47 +0000
Message-ID: <205613.c2155271385@nixpkgs.nixlore.dev>
In-Reply-To: <205613@nixpkgs.nixlore.dev>
References: <205613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205613#issuecomment-2155271385
X-GitHub-Login: drdaeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: if the UI is completely unavailable or unresponsive, hardware acceleration can be disabled by editing `~/.config/whatsapp-for-linux/settings.conf`:
```ini
[web]
hw-accel = 2
```

Alternatively, I found out that `WEBKIT_DISABLE_DMABUF_RENDERER=1` helps in my case, but unlike OP I have "AcceleratedSurfaceDMABuf was unable to construct a complete framebuffer" errors in the console output, indicating it's webkit2gtk bug.
