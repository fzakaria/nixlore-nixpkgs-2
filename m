From: "ultinous-kszegi" <ultinous-kszegi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latest ansible fails to run with "unsupported locale setting"
Date: Thu, 05 Dec 2024 20:05:32 +0000
Message-ID: <223151.c2521289953@nixpkgs.nixlore.dev>
In-Reply-To: <223151@nixpkgs.nixlore.dev>
References: <223151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223151#issuecomment-2521289953
X-GitHub-Login: ultinous-kszegi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marcelomrwin 
> `LC_ALL="C.UTF-8" ansible-playbook ...`
> 
> Fixed the issue. Don't need to change anything.

IMO things **do** need to change
 As @Foosec written:
> This is still an issue, reading into this LC_ALL nowadays should typically go unset, maybe ansible should look at different locale settings like LANG instead?

A non-contrived example: as a non-native English speaker, who works mostly in English (as many people in IT), I set my locale to an English variant, but there is no way in flaming hell that my `LC_MEASUREMENT` will be set to a non-SI locale, or that my `LC_TIME` will be set to some non hierarchically descending, illogically ordered format.
Or god forbid that my `LC_MONETARY` is set to one that defaults to Euro. Long story short, no `en_` locale variant is acceptable for me, neither is some unspecific like `C.UTF-8` - both creates a crap desktop experience on GUI.
Come on, it's 2025 soon, different `LC_` variables are decades old...
`LC_LOCALE` overrides each and every one of those.
Setting `LC_ALL`doesn't "fix everything", it just makes ansible happy. For no obvious reason.

Checking that the configured locales (which are relevant to your program) support UTF-8 doesn't equal to checking that the system has an uniform locale setting for **all** locale variables, **and** that it happens to be an UTF-8 one
