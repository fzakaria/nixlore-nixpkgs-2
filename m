From: "skyvine" <skyvine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `rustracer` fails to build on unstable
Date: Sun, 18 Apr 2021 03:07:22 +0000
Message-ID: <119155.c821922884@nixpkgs.nixlore.dev>
In-Reply-To: <119155@nixpkgs.nixlore.dev>
References: <119155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119155#issuecomment-821922884
X-GitHub-Login: skyvine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the tip. I tried adding this to my overlays:

```
    (rustracer.overrideAttrs (old: rec {
      version = "2.1.45";
      src = fetchFromGitHub {
        owner = "racer-rust";
        repo = "racer";
        rev = "v${version}";
        sha256 = "sha256-8Is+RBfcXKbGSFzYoolLHs30rxlNI//xVGEOhxP2TV8=";
      };
    }))
```

But it's still compiling 2.1.40 and I'm not sure why. It's part of a custom list of packages that I'm referring to by the name of the list, so I'm certain this form is being used.
