From: "hannesweisbach" <hannesweisbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Cocoa to propagatedBuildInputs for tk
Date: Mon, 26 Oct 2020 11:00:37 +0000
Message-ID: <96267.c716473858@nixpkgs.nixlore.dev>
In-Reply-To: <96267@nixpkgs.nixlore.dev>
References: <96267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96267#issuecomment-716473858
X-GitHub-Login: hannesweisbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey,

I don't know but I'm not sure how it could? How causes *adding* Cocoa to propagatedBuildInputs a *missing/not found* `tkinter ffi`? (Cocoa was a dependency before, I just moved it from `buildInputs` to `propagatedBuildInputs` for it to be available in the public link interface.)

Does it compile without the patch?

`tkinter` is optional for the python packages (`tkinter ? null`) and I think the default on macOS is a minimal python version where `stripTkinter = true` and:
```
[…]
optionalString stripTkinter ''
    rm -R $out/lib/python*/tkinter
" […]
```

which could definitely cause your issue. I think. Maybe. Likely.
