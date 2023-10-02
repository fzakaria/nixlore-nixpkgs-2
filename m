From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: init at 0.17.0
Date: Mon, 02 Oct 2023 07:14:52 +0000
Message-ID: <258341.c1742507640@nixpkgs.nixlore.dev>
In-Reply-To: <258341@nixpkgs.nixlore.dev>
References: <258341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258341#issuecomment-1742507640
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR, I was interested in giving this project a try.

I just tested on my laptop with sway as the window manager and for me it always crashes a few seconds after pressing the 'Create Collection' or 'Open Collection' button with the following output on the command line:

```
Preferences file is located at: /home/mschwaig/.config/bruno/preferences.json
DRI driver not from this Mesa build ('23.1.5' vs '23.1.7')
failed to bind extensions
DRI driver not from this Mesa build ('23.1.5' vs '23.1.7')
failed to bind extensions
DRI driver not from this Mesa build ('23.1.5' vs '23.1.7')
failed to bind extensions
DRI driver not from this Mesa build ('23.1.5' vs '23.1.7')
failed to bind extensions
[1739956:1002/090519.546395:ERROR:gl_surface_presentation_helper.cc(260)] GetVSyncParametersIfAvailable() failed for 1 times!
[1739956:1002/090524.173005:ERROR:gl_surface_presentation_helper.cc(260)] GetVSyncParametersIfAvailable() failed for 2 times!
[1739956:1002/090547.642738:ERROR:gl_surface_presentation_helper.cc(260)] GetVSyncParametersIfAvailable() failed for 3 times!

(bruno:1739839): GLib-GIO-ERROR **: 09:05:58.738: No GSettings schemas are installed on the system
fish: Job 1, 'bruno' terminated by signal SIGTRAP (Trace or breakpoint trap)
```

The relevant error message seems to be the `GLib-GIO-ERROR` one as the app seems fine until that one shows up. Sadly I don't know anything about `GSettings schemas`.
