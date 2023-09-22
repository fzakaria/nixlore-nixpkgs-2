From: "izelnakri" <izelnakri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update request: noto-fonts-emoji significantly slow down derivation build/compile times for OS image building
Date: Fri, 22 Sep 2023 04:41:24 +0000
Message-ID: <256620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256620
X-GitHub-Login: izelnakri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: noto-fonts-emoji 

This package currently causes a major(1h+ compile time on a Intel i7-8565U (8) @ 4.600GHz) increase in OS image build times when I cross compile a configured NixOS arm image from x86 system on my raspberry pi. Normally I wouldn't have created a github issue for this, however the compile time is too significant that it needs to be investigated, it currently takes about half as much time as compiling linux kernel itself. After the linux kernel compilation, it is also the 2nd slowest derivation to take most time to complete, thus results in major issues & lead time in terms of UX.

My initial observation is that `zopflipng` command gets executed one by one for hundreds of .png files. Something like this:
```bash $ zopflipng -y "build/quantized_pngs/emoji_u1f1ea_1f1ea.png" "build/compressed_pngs/emoji_u1f1ea_1f1ea.png" 1> /dev/null 2>&1```. 

There should be a way to batch process these png files, not create them by default(if not really needed), or even better create a sprite for them if possible. 

Please have a look into how we can optimize this derivation and if needed add options to make it compile slower if certain files/configs are needed for advanced users. A simple font download/config shouldn't take 1 hour to compile on a modern machine.

**Notify maintainers**

@jopejoe1 @nicoo @wegank @natsukagami @laalsaas @sternenseemann @06kellyjac

---
GitHub: https://github.com/NixOS/nixpkgs/issues/256620
