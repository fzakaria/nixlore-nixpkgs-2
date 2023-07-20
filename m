From: "angryzor" <angryzor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox Guest Additions screen resizing not working with VMSVGA since recent update
Date: Thu, 20 Jul 2023 17:55:15 +0000
Message-ID: <243671.c1644353329@nixpkgs.nixlore.dev>
In-Reply-To: <243671@nixpkgs.nixlore.dev>
References: <243671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243671#issuecomment-1644353329
X-GitHub-Login: angryzor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the first failure is caused originally by the same problem as the second failure:

```
00:22:42.099971 VMMDev: Guest Log: 16:55:51.835845 main     VBoxService 7.0.8 r156879 (verbosity: 0) linux.amd64 (Apr 17 2023 18:38:33) release log
00:22:42.099984 VMMDev: Guest Log: 16:55:51.835847 main     Log opened 2023-07-20T16:55:51.835840000Z
00:22:42.100273 VMMDev: Guest Log: 16:55:51.836165 main     OS Product: Linux
00:22:42.100307 VMMDev: Guest Log: 16:55:51.836206 main     OS Release: 6.1.37
00:22:42.100340 VMMDev: Guest Log: 16:55:51.836238 main     OS Version: #1-NixOS SMP PREEMPT_DYNAMIC Sat Jul  1 11:16:27 UTC 2023
00:22:42.100377 VMMDev: Guest Log: 16:55:51.836270 main     Executable: /nix/store/53d62dqgh899r0lwrr34qh8pvmnqp1g2-VirtualBox-GuestAdditions-7.0.8-6.1.37/bin/VBoxService
00:22:42.100384 VMMDev: Guest Log: 16:55:51.836271 main     Process ID: 668
00:22:42.100387 VMMDev: Guest Log: 16:55:51.836272 main     Package type: LINUX_64BITS_GENERIC
00:22:42.110010 VMMDev: Guest Log: 16:55:51.845886 main     VMSVGA DRM resizing client not started, rc=VERR_FILE_NOT_FOUND
00:22:42.110123 VMMDev: Guest Log: 16:55:51.846011 main     7.0.8 r156879 started. Verbose level = 0
00:22:42.110347 VMMDev: Guest Log: 16:55:51.846225 main     vbglR3GuestCtrlDetectPeekGetCancelSupport: Supported (#1)
```
->
```c
VBGLR3DECL(int) VbglR3DrmClientStart(void)
{
#if defined(RT_OS_LINUX)
    const char *apszArgs[2] = { VBOX_DRMCLIENT_EXECUTABLE, NULL }; /** @todo r=andy Pass path + process name as argv0? */
    return VbglR3DrmStart(VBOX_DRMCLIENT_EXECUTABLE, apszArgs);
#else
    return VERR_NOT_SUPPORTED;
#endif
}
```

I'll see if I can make a patch.
