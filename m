From: "segator" <segator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: displaylink / evdi build broken
Date: Sun, 04 Feb 2024 14:50:11 +0000
Message-ID: <200124.c1925782589@nixpkgs.nixlore.dev>
In-Reply-To: <200124@nixpkgs.nixlore.dev>
References: <200124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200124#issuecomment-1925782589
X-GitHub-Login: segator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to apply the patch mentioned in kernel 6.7.2 and it fails

```
/nix/store/zrqk5y7p1dk040a22cca8cy3hm978x9a-linux-6.7.2-dev/lib/modules/6.7.2/source/include/linux/dma-mapping.h:89:>
   89 |                 unsigned long len)
      |                 ~~~~~~~~~~~~~~^~~
/build/source/module/evdi_painter.c: At top level:
/build/source/module/evdi_painter.c:1308:6: error: conflicting types for 'evdi_painter_i2c_data_notify'; have 'bool(>
 1308 | bool evdi_painter_i2c_data_notify(struct evdi_painter *painter, struct i2c_msg *msg)
      |      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/module/evdi_drm_drv.h:196:6: note: previous declaration of 'evdi_painter_i2c_data_notify' with type 'b>
  196 | bool evdi_painter_i2c_data_notify(struct evdi_painter *painter, struct i2c_msg *msg);
      |      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
```
