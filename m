From: "wirew0rm" <wirew0rm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picoscope: 6.14.44 -> 7.0.83
Date: Wed, 17 Nov 2021 19:02:00 +0000
Message-ID: <144833.c971883090@nixpkgs.nixlore.dev>
In-Reply-To: <144833@nixpkgs.nixlore.dev>
References: <144833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144833#issuecomment-971883090
X-GitHub-Login: wirew0rm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the fix, I had to change my locale from de_DE to en_GB, strace showed that it was crashing while trying to load `/nix/store/d0zmvdgfkhfg1v0z5b9ginagdbks7fq6-picoscope-7.0.85-1r9526/lib/en-US/Pico.Resources.resources.dll` which does not exist. Not completely sure what happens there, but i can say that:
``` bash
$ LANG=de_DE picoscope # crashes
$ LANG=it_IT picoscope # crashes
$ LANG=en_GB picoscope # works
$ LANG=en_US picoscope # also works
```
This is a little bit strange because the en_US folder does not exist while de_DE and it_IT actually do.
Changing the language inside of the Application also works for all the languages.

I also tested with the scope connected and everything works. I can do a PR with the bumped versions later.
