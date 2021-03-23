From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flutter 1.22.4 -> 2.0.3, dart 2.10.5 -> 2.12.2
Date: Tue, 23 Mar 2021 19:59:50 +0000
Message-ID: <117116.c805197065@nixpkgs.nixlore.dev>
In-Reply-To: <117116@nixpkgs.nixlore.dev>
References: <117116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117116#issuecomment-805197065
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added the `inherit version` and removed the find command, looks like it works fine (building an app worked without issues, but I obviously didn't test everything).

> But yeah, maybe it would be better to document this somewhere.

Actually, if you run `flutter doctor` without chrome specified it will tell you to set `CHROME_EXECUTABLE`:
```
Doctor summary (to see all details, run flutter doctor -v):
[✓] Flutter (Channel stable, 2.0.3, on Linux, locale en_GB.UTF-8)
[✓] Android toolchain - develop for Android devices (Android SDK version 30.0.3)
[✗] Chrome - develop for the web (Cannot find Chrome executable at google-chrome)
    ! Cannot find Chrome. Try setting CHROME_EXECUTABLE to a Chrome executable.
[✓] Android Studio (version 4.0)
[!] Connected device
    ! No devices available

! Doctor found issues in 2 categories.
```

So I think it'll be fine if we don't really document this as flutter already made that env variable easily discoverable.
