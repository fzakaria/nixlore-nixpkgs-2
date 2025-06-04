From: "ryjelsum" <ryjelsum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nix-serve:_cannot_determine_user=E2=80=99s_home_directory?=
Date: Wed, 04 Jun 2025 00:48:32 +0000
Message-ID: <154260.c2937902688@nixpkgs.nixlore.dev>
In-Reply-To: <154260@nixpkgs.nixlore.dev>
References: <154260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154260#issuecomment-2937902688
X-GitHub-Login: ryjelsum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've seemed to trigger this issue trying to upgrade from NixOS 24.11 channel to NixOS 25.05 channel using my cache/remote build server. It was seemingly working before attempting to upgrade my channel, though I'd honestly not used it that much before this point, so it may have been an issue with something I'd just not tried. Changing ownership of the key to the UID/GID 62540 did not help the issue, and neither does the initial suggestion of setting `systemd.services.nix-serve.environment.HOME = "/";`. Relevant logs:
On the build server:
```
Jun 03 17:27:27 saulot nix-daemon[1837]: accepted connection from pid 1197, user 62540
Jun 03 17:27:27 saulot nix-serve-start[2098]: terminate called after throwing an instance of 'nix::Error'
Jun 03 17:27:27 saulot nix-serve-start[2098]:   what():  error: cannot determine user's home directory
Jun 03 17:27:27 saulot systemd-coredump[2099]: Process 2098 (nix) of user 62540 terminated abnormally with signal 6/ABRT, processing...
Jun 03 17:27:27 saulot systemd[1]: Started Process Core Dump (PID 2099/UID 0).
Jun 03 17:27:27 saulot systemd-timesyncd[515]: Contacted time server [2602:fb95:16::123]:123 (2.nixos.pool.ntp.org).
Jun 03 17:27:27 saulot systemd-coredump[2100]: [🡕] Process 2098 (nix) of user 62540 dumped core.
                                               
                                               Module libkeyutils.so.1 without build-id.
                                               Module libkrb5support.so.0 without build-id.
                                               Module libcom_err.so.3 without build-id.
                                               Module libk5crypto.so.3 without build-id.
                                               Module libkrb5.so.3 without build-id.
                                               Module libunistring.so.5 without build-id.
                                               Module libattr.so.1 without build-id.
                                               Module libbrotlicommon.so.1 without build-id.
                                               Module libaws-c-common.so.1 without build-id.
                                               Module libaws-c-sdkutils.so.1.0.0 without build-id.
                                               Module libaws-c-compression.so.1.0.0 without build-id.
                                               Module libaws-checksums.so.1.0.0 without build-id.
                                               Module libaws-c-cal.so.1.0.0 without build-id.
                                               Module libs2n.so.1 without build-id.
                                               Module libaws-c-io.so.1.0.0 without build-id.
                                               Module libaws-c-http.so.1.0.0 without build-id.
                                               Module libaws-c-auth.so.1.0.0 without build-id.
                                               Module libaws-c-s3.so.0unstable without build-id.
                                               Module libaws-c-event-stream.so.1.0.0 without build-id.
                                               Module libaws-c-mqtt.so.1.0.0 without build-id.
                                               Module libgssapi_krb5.so.2 without build-id.
                                               Module libpsl.so.5 without build-id.
                                               Module libidn2.so.0 without build-id.
                                               Module libnghttp2.so.14 without build-id.
                                               Module libxml2.so.2 without build-id.
                                               Module liblzma.so.5 without build-id.
                                               Module libbz2.so.1 without build-id.
                                               Module libzstd.so.1 without build-id.
                                               Module libacl.so.1 without build-id.
                                               Module libz.so.1 without build-id.
                                               Module libssh2.so.1 without build-id.
                                               Module libpcre2-8.so.0 without build-id.
                                               Module libllhttp.so.9.2 without build-id.
                                               Module libcpuid.so.17 without build-id.
                                               Module libbrotlidec.so.1 without build-id.
                                               Module libbrotlienc.so.1 without build-id.
                                               Module libseccomp.so.2 without build-id.
                                               Module libaws-crt-cpp.so without build-id.
                                               Module libaws-cpp-sdk-core.so without build-id.
                                               Module libaws-cpp-sdk-s3.so without build-id.
                                               Module libaws-cpp-sdk-transfer.so without build-id.
                                               Module libarchive.so.13 without build-id.
                                               Module libgit2.so.1.9 without build-id.
                                               Module libboost_context.so.1.87.0 without build-id.
                                               Module libgcc_s.so.1 without build-id.
                                               Module libstdc++.so.6 without build-id.
                                               Module liblowdown.so.1 without build-id.
                                               Module libeditline.so.1 without build-id.
                                               Stack trace of thread 2098:
                                               #0  0x00007f6163e99cdc __pthread_kill_implementation (libc.so.6 + 0x99cdc)
                                               #1  0x00007f6163e413c6 raise (libc.so.6 + 0x413c6)
                                               #2  0x00007f6163e2893a abort (libc.so.6 + 0x2893a)
                                               #3  0x00007f61642adc3d _ZN9__gnu_cxx27__verbose_terminate_handlerEv.cold (libstdc++.so.6 + 0xadc3d)
                                               #4  0x00007f61642bf1ca _ZN10__cxxabiv111__terminateEPFvvE (libstdc++.so.6 + 0xbf1ca)
                                               #5  0x00007f61642ad7e9 _ZSt9terminatev (libstdc++.so.6 + 0xad7e9)
                                               #6  0x00007f61642bf447 __cxa_throw (libstdc++.so.6 + 0xbf447)
                                               #7  0x00007f61649eb901 _ZN3nix9getHomeOfB5cxx11Ej.cold (libnixutil.so + 0x5b901)
                                               #8  0x00007f6164a8dc2e _ZZN3nix7getHomeB5cxx11EvENKUlvE_clEv.isra.0 (libnixutil.so + 0xfdc2e)
                                               #9  0x00007f6164a6eacf _ZN3nix7getHomeB5cxx11Ev (libnixutil.so + 0xdeacf)
                                               #10 0x00007f6164a79918 _ZN3nix12getConfigDirB5cxx11Ev (libnixutil.so + 0xe9918)
                                               #11 0x00007f6164a7c9fc _ZN3nix13getConfigDirsB5cxx11Ev (libnixutil.so + 0xec9fc)
                                               #12 0x00007f616478af81 _ZN3nix18getUserConfigFilesB5cxx11Ev (libnixstore.so + 0x18af81)
                                               #13 0x00007f616478ce10 _ZN3nix8SettingsC2Ev (libnixstore.so + 0x18ce10)
                                               #14 0x00007f61646ec06e _sub_I_65535_0.0 (libnixstore.so + 0xec06e)
                                               #15 0x00007f61650b363e call_init (ld-linux-x86-64.so.2 + 0x463e)
                                               #16 0x00007f61650b373c _dl_init (ld-linux-x86-64.so.2 + 0x473c)
                                               #17 0x00007f61650cc7e0 _dl_start_user (ld-linux-x86-64.so.2 + 0x1d7e0)
                                               ELF object binary architecture: AMD x86-64
Jun 03 17:27:27 saulot systemd[1]: systemd-coredump@13-2099-0.service: Deactivated successfully.
```
This is after attempting to `nix-channel --update` to 25.05 on a build target, which looks like this on that end, though it can be triggered by simply `curl`ing one of the HTTP paths as shown in the final line:
```
jrg@tremere ~$ sudo nix-channel --update                                                                                                                                               
unpacking 3 channels...
warning: error: unable to download 'http://saulot:5000/nar/gm3nmlxb87rfkv5ylr5y8lmla9gfv19q-19rwf0ckjv7n8qfa7g053grlsql5kz871czvh3la6fc9yh1q9cvp.nar': HTTP error 200 (curl error: Transferred a partial file); retrying in 318 ms
warning: error: unable to download 'http://saulot:5000/nar/8fbwrdjnkysqayqwc19y2gcw082jd5rq-0wb0z0fhh77m4kd3hfz97m9msib2crs3rgkqd3ihjb1vd34jshca.nar': HTTP error 200 (curl error: Transferred a partial file); retrying in 335 ms
^Cerror: interrupted by the user
jrg@tremere ~$ curl http://saulot:5000/nar/8fbwrdjnkysqayqwc19y2gcw082jd5rq-0wb0z0fhh77m4kd3hfz97m9msib2crs3rgkqd3ihjb1vd34jshca.nar 
curl: (18) end of response with 199230168 bytes missing
```

I did manage to solve this issue by configuring the nix-serve user as a system user with UID/GID 62540:
```
  users.users.nix-serve = {
    name = "nix-serve";
    group = "nix-serve";
    uid = 62540;
    isSystemUser = true;
    createHome = false;
    useDefaultShell = true;
  };
  users.groups.nix-serve = { gid = 62540; };
```
