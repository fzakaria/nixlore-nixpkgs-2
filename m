From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: magic-vlsi false build on macOS
Date: Sun, 29 Nov 2020 12:06:01 +0000
Message-ID: <105310.c735383403@nixpkgs.nixlore.dev>
In-Reply-To: <105310@nixpkgs.nixlore.dev>
References: <105310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105310#issuecomment-735383403
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the build log:

```
grTCairo4.c:14:10: fatal error: 'cairo/cairo-xlib.h' file not found
```

Which is definitely not the case when building on Linux (which I tested on a recent update.) I have a new Mac on the way but unfortunately it's Apple Silicon, so I'm not sure how easily it will be to diagnose and fix this. I suspect it's probably something we've run into before, and is just a matter of getting the right `buildInput` to work, or whatever. Maybe someone else knows the proper way to use/include Cairo here, because I suspect that's the main issue.

If you can submit a patch, we can use @ofborg in order to test it on `x86_64-darwin`, at least...
