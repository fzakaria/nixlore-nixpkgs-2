From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosTests.keymap.qwertz fails on aarch64-linux
Date: Thu, 09 Dec 2021 23:03:06 +0000
Message-ID: <147294.c990381742@nixpkgs.nixlore.dev>
In-Reply-To: <147294@nixpkgs.nixlore.dev>
References: <147294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147294#issuecomment-990381742
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm thinking this is a race condition with sending keys too fast, maybe made worse when a builder is under high load. Something like this perhaps?
>
> ```diff
> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> index 643446f313e..adacca47abe 100755
> --- a/nixos/lib/test-driver/test-driver.py
> +++ b/nixos/lib/test-driver/test-driver.py
> @@ -904,6 +904,7 @@ class Machine:
>      def send_key(self, key: str) -> None:
>          key = CHAR_TO_KEY.get(key, key)
>          self.send_monitor_command("sendkey {}".format(key))
> +        time.sleep(0.01)
> 
>      def start(self) -> None:
>          if self.booted:
> ```
i've run some tests on my rpi4b and found that applying this patch fixes the issue even with load and no delay(i still think we should leave the delay)
```diff
diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index c7c3d747464..fa3e25afb03 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -835,6 +835,7 @@ in

     # FIXME: Consolidate this one day.
     virtualisation.qemu.options = mkMerge [
+      [ "-device virtio-keyboard" ]
       (mkIf pkgs.stdenv.hostPlatform.isx86 [
         "-usb" "-device usb-tablet,bus=usb-bus.0"
       ])
```
<pre><del>0.02 sometimes works if there is no other load
at least 0.04 is needed to sometimes not fail when i run `stress -c 4`
0.1 is safe

according to this [paper](https://userinterfaces.aalto.fi/136Mkeystrokes/resources/chi-18-analysis.pdf)
the average inter-key interval of a human is 238ms

INTER-KEY INTERVALS Average inter-key interval is 238.656 ms
(SD = 111.6). A lower bound of about 60 ms can be observed.</del></pre>
