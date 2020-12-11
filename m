From: "SebastienWae" <SebastienWae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: broadcom-wl-dkms: Doesn't compile with kernel >= 5.9
Date: Fri, 11 Dec 2020 08:38:16 +0000
Message-ID: <101040.c743055954@nixpkgs.nixlore.dev>
In-Reply-To: <101040@nixpkgs.nixlore.dev>
References: <101040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101040#issuecomment-743055954
X-GitHub-Login: SebastienWae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason @bagnaram's patch was on the wrong lines for me.
```diff
diff --git a/src/wl/sys/wl_linux.c b/src/wl/sys/wl_linux.c
index 0d05100..7a972b9 100644
--- a/src/wl/sys/wl_linux.c
+++ b/src/wl/sys/wl_linux.c
@@ -1643,8 +1643,13 @@ wl_ioctl(struct net_device *dev, struct ifreq *ifr, int cmd)
 		goto done2;
 	}
 
+#if LINUX_VERSION_CODE >= KERNEL_VERSION(5, 9, 0)
+if (uaccess_kernel())
+  buf = ioc.buf;
+#else
 	if (segment_eq(get_fs(), KERNEL_DS))
 		buf = ioc.buf;
+#endif
 
 	else if (ioc.buf) {
 		if (!(buf = (void *) MALLOC(wl->osh, MAX(ioc.len, WLC_IOCTL_MAXLEN)))) {

```
