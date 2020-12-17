From: "sir4ur0n" <sir4ur0n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zsa: init at unstable-2020-12-16
Date: Thu, 17 Dec 2020 10:24:33 +0000
Message-ID: <91203.c747350726@nixpkgs.nixlore.dev>
In-Reply-To: <91203@nixpkgs.nixlore.dev>
References: <91203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91203#issuecomment-747350726
X-GitHub-Login: sir4ur0n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: I have managed to test, the problem is that `export NIX_PATH=nixpkgs=/path/to/my/clone/nixpkgs` is not well taken into account during the `nixos-rebuild` step.
Anyway, by switching to `su` and repeating those steps, I managed to test this.

I updated the Git commit and SHA as such (to support Moonlander):
```diff
-    rev = "39ada98c490156afc8dd14f7efe2bf9cbf200361";
-    sha256 = "1nxral952sfdsjrfj8p22873zs89lwswlip4i9xv4a32r368h627";
+    rev = "e5dde3c700beab39fb941c6941e55535bf9b2af6";
+    sha256 = "0pkybi32r1hrmpa1mc8qlzhv7xy5n5rr5ah25lbr0cipp1bda417";
```

Note that while flashing works, I still get some errors (warnings?) during flashing (but they don't seem to disturb the flashing):
```
$ wally-cli moonlander_moonlander-default-layout_xbJpL_wy5xo.bin
⠏ Press the reset button of your keyboard.2020/12/17 11:06:39 handle_events: error: libusb: interrupted [code -10]
⠏ Press the reset button of your keyboard.2020/12/17 11:06:40 handle_events: error: libusb: interrupted [code -10]
 0 / 58784 [---------------------------------------------------------------------------------------------------------]   0.00%2020/12/17 11:06:40 handle_events: error: libusb: interrupted [code -10]
 58784 / 58784 [=================================================================================================] 100.00% 14s
Your keyboard was successfully flashed and rebooted. Enjoy the new firmware!
```

That being said, the USB Chrome connection now works on https://configure.ergodox-ez.com/train :heart_eyes: So thank you very much @davidak :bow: 

Once it's updated to the latest udev rules version from Wally, would someone mind reviewing/merging please? :bow:
