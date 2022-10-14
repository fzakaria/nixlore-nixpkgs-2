From: "fstamour" <fstamour@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keepassxc tests are failing
Date: Fri, 14 Oct 2022 02:19:34 +0000
Message-ID: <192247.c1278383603@nixpkgs.nixlore.dev>
In-Reply-To: <192247@nixpkgs.nixlore.dev>
References: <192247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192247#issuecomment-1278383603
X-GitHub-Login: fstamour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found this issue when looking if somebody else has the same problem than me: when I try to open a database (or press `ctrl-o`, like the test does) keepassxc crashes, leaving the following in the console:

```
(keepassxc:153086): GLib-GIO-ERROR **: 22:05:01.981: Settings schema 'org.gtk.Settings.FileChooser' is not installed
fish: Job 1, 'keepassxc' terminated by signal SIGTRAP (Trace or breakpoint trap)
```

I have no idea if it's related, but it's at the very least suspicious that my keepassxc crashes at the same place that it crashes in the tests.

---

I found this other issue with the same error message but for another application (usbimager): #193985  . It was fix 9 days ago.

---

I also found this PR #175104 that mentions both GTK and Qt, _might_ be related too.

---

Hopes this helps, sorry for the uncertainty, I don't have more time to investigate :sweat_smile:
