From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/spice-webdavd: init
Date: Tue, 16 Aug 2022 02:59:37 +0000
Message-ID: <186536.c1216087330@nixpkgs.nixlore.dev>
In-Reply-To: <186536@nixpkgs.nixlore.dev>
References: <186536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186536#issuecomment-1216087330
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I originally developed this for [UTM's](https://getutm.app/) nice graphical directory share feature.

From what I understand, if you run qemu with the following options, you can set up a spice socket with the relevant features:
```
-spice port=5900,addr=127.0.0.1,disable-ticketing
-device virtio-serial
-chardev spicevmc,id=spicechannel0,debug=0,name=vdagent
-device virtserialport,chardev=spicechannel0,name=com.redhat.spice.0
-device virtserialport,chardev=charchannel1,id=channel1,name=org.spice-space.webdav.0
-chardev spiceport,name=org.spice-space.webdav.0,id=charchannel1
```

Then, you can share a folder by using `remote-viewer --spice-shared-dir=/path/to/share spice://127.0.0.1:5900`. Once opened, click the menu button in the top right (three horizontal lines), select the "Preferences" option, then check "Share folder" and close the Preferences window.

Now, in the guest, `sudo mount -t davfs http://127.0.0.1:9843 /path/to/mount` should connect if you enter a blank username and password.

I'm not sure how to make a NixOS test out of this. I tried for a bit but I don't know how to make the nested virtualization work properly.
