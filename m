From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualbox 6.1.22 fails to load libpulse.so
Date: Fri, 21 May 2021 01:03:44 +0000
Message-ID: <123851.c845579963@nixpkgs.nixlore.dev>
In-Reply-To: <123851@nixpkgs.nixlore.dev>
References: <123851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123851#issuecomment-845579963
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing a bit of digging, in 6.1.18, `libpulse.so` was loaded with:
```
rc = RTLdrLoad(VBOX_PULSE_LIB, &hLib);
```
in 6.1.22, `libpulse.so` is loaded with:
```
rc = RTLdrLoadSystemEx(VBOX_PULSE_LIB, RTLDRLOAD_FLAGS_NO_UNLOAD, &hLib);
```
And the `VERR_INVALID_PARAMETER` return seems to be coming back from this assertion:
```
AssertReturn(!(fFlags & ~RTLDRLOAD_FLAGS_VALID_MASK), VERR_INVALID_PARAMETER);
```

I needed to use the virtualbox to attend a meeting, so I just hacked the load back to the 6.1.18 behaviour:

```
diff -rc VirtualBox-6.1.22.orig/src/VBox/Devices/Audio/DrvHostAudioPulseAudioStubs.cpp VirtualBox-6.1.22/src/VBox/Devices/Audio/DrvHostAudioPulseAudioStubs.cpp
*** VirtualBox-6.1.22.orig/src/VBox/Devices/Audio/DrvHostAudioPulseAudioStubs.cpp       2021-04-28 09:27:05.000000000 -0700
--- VirtualBox-6.1.22/src/VBox/Devices/Audio/DrvHostAudioPulseAudioStubs.cpp    2021-05-20 14:10:59.988093502 -0700
***************
*** 333,339 ****
      rc = g_rc;
      AssertMsgReturn(rc == VERR_IPE_UNINITIALIZED_STATUS, ("g_rc=%Rrc\n", rc), rc);

!     rc = RTLdrLoadSystemEx(VBOX_PULSE_LIB, RTLDRLOAD_FLAGS_NO_UNLOAD, &hLib);
      if (RT_SUCCESS(rc))
      {
          unsigned i;
--- 333,339 ----
      rc = g_rc;
      AssertMsgReturn(rc == VERR_IPE_UNINITIALIZED_STATUS, ("g_rc=%Rrc\n", rc), rc);

!     rc = RTLdrLoad(VBOX_PULSE_LIB, &hLib); /* XXX: revert to 6.1.18 */
      if (RT_SUCCESS(rc))
      {
          unsigned i;
```

This may not be the *right* thing to do, but it works. If there is no objection, I'll file a PR...
