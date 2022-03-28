From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: breitbandmessung build fails due to missing command: autoPatchelfFile
Date: Mon, 28 Mar 2022 15:08:49 +0000
Message-ID: <166086.c1080774376@nixpkgs.nixlore.dev>
In-Reply-To: <166086@nixpkgs.nixlore.dev>
References: <166086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166086#issuecomment-1080774376
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not entirely sure, but I just replaced `autoPatchelfFile` with `autoPatchelf` without any other changes, and it still seems to build (in an older nixpkgs version before that python rewrite).

On the latest nixpkgs master, I can get the build working with:
```patch
- autoPatchelfFile $out/opt/Breitbandmessung/breitbandmessung
+ autoPatchelf $out/opt/Breitbandmessung
```

Now the GUI shows a curious error, though:
> Da ist etwas schiefgelaufen...
> Ihr Betriebssystem wird von dieser Anwendung nicht unterstützt

which roughly translates to:
> Something went wrong...
> Your operating system isn't supported by this application.

I get the same error when I try to run `breitbandmessung` from an older nixpkgs state that still has `autoPatchelfFile`, though.
So, it doesn't seem related to the patchelf change.
