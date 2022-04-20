From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-cryptsetup is broken when used with tpm2
Date: Wed, 20 Apr 2022 19:50:43 +0000
Message-ID: <167994.c1104396515@nixpkgs.nixlore.dev>
In-Reply-To: <167994@nixpkgs.nixlore.dev>
References: <167994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167994#issuecomment-1104396515
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We (@Mic92, @Luis-Hebendanz) just had a discussion in Mumble about this. Our proposed solution would be something like this in cryptsetup (untested!):
```patch
diff --git a/lib/luks2/luks2_token.c b/lib/luks2/luks2_token.c
index 61be376..37befe8 100644
--- a/lib/luks2/luks2_token.c
+++ b/lib/luks2/luks2_token.c
@@ -151,12 +151,10 @@ crypt_token_load_external(struct crypt_device *cd, const char *name, struct cryp

        token = &ret->u.v2;

-       r = snprintf(buf, sizeof(buf), "%s/libcryptsetup-token-%s.so", crypt_token_external_path(), name);
+       r = snprintf(buf, sizeof(buf), "libcryptsetup-token-%s.so", name);
        if (r < 0 || (size_t)r >= sizeof(buf))
                return -EINVAL;

-       assert(*buf == '/');
-
        log_dbg(cd, "Trying to load %s.", buf);

        h = dlopen(buf, RTLD_LAZY);
```
This would allow us to load the libraries from the default library search path that we can alter using our default tools like patchelf.
This should not weaken security since `LD_LIBRARY_PATH` cannot be set on setuid binaries.
