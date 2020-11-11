From: "bagnaram" <bagnaram@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: broadcom-wl-dkms: Doesn't compile with kernel >= 5.9
Date: Wed, 11 Nov 2020 02:25:32 +0000
Message-ID: <101040.c725087088@nixpkgs.nixlore.dev>
In-Reply-To: <101040@nixpkgs.nixlore.dev>
References: <101040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101040#issuecomment-725087088
X-GitHub-Login: bagnaram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a fix for it @mannp : Create the file `linux-5.9.patch` and apply to the broadcom-sta package

```diff
diff --git a/src/wl/sys/wl_linux.c b/src/wl/sys/wl_linux.c
index c8c168d..39706ae 100644
--- a/src/wl/sys/wl_linux.c
+++ b/src/wl/sys/wl_linux.c
@@ -1647,9 +1647,13 @@ wl_ioctl(struct net_device *dev, struct ifreq *ifr, int cmd)
                goto done2;
        }

+#if LINUX_VERSION_CODE >= KERNEL_VERSION(5, 9, 0)
+       if (uaccess_kernel())
+               buf = ioc.buf;
+#else
        if (segment_eq(get_fs(), KERNEL_DS))
                buf = ioc.buf;
-
+#endif
        else if (ioc.buf) {
                if (!(buf = (void *) MALLOC(wl->osh, MAX(ioc.len, WLC_IOCTL_MAXLEN)))) {
                        bcmerror = BCME_NORESOURCE;
```
