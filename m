From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: Update Darwin bootstrap files
Date: Tue, 28 Mar 2023 14:05:24 +0000
Message-ID: <222717.c1486960428@nixpkgs.nixlore.dev>
In-Reply-To: <222717@nixpkgs.nixlore.dev>
References: <222717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222717#issuecomment-1486960428
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe almost all the packages in #180931 now build on x86_64-darwin, or at least at some point.

I wouldn’t be surprised. I lost momentum when I got blocked on bootstrap-tools stuff. Doing them separately was probably the right approach anyway.

> In the meantime, it is currently difficult to build GTK-dependent packages with `darwin.apple_sdk_11_0.callPackage` without hacks, simply because of the `propagatedBuildInputs` here:

MoltenVK has a similar problem. It can’t currently be used with any library that propagates SDK-based build inputs (like `libGLU`).

> And I think bumping everything to 11.0 is the most direct way to solve this...

The reason why I’m exploring exposing `pkgsDarwinSDK.v11_0` (or something to that effect) is to continue supporting users on older versions of macOS and the source-based SDK. I’d also like to see at least the 13.0 SDK for MoltenVK because of the added features Metal 3 enables, but bumping stdenv to 13.0 now isn’t really reasonable.
