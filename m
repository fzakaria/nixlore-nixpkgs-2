From: "sveitser" <sveitser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.black: 20.8b1 -> 21.4b2
Date: Fri, 30 Apr 2021 06:29:32 +0000
Message-ID: <120684.c829873051@nixpkgs.nixlore.dev>
In-Reply-To: <120684@nixpkgs.nixlore.dev>
References: <120684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120684#issuecomment-829873051
X-GitHub-Login: sveitser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could for example add a `/build/.git` file to make black detect `/build` as the project root.

```nix
preCheck = ''
    export PATH="$PATH:$out/bin"

    # Make /build the project root for black tests.
    # If the paths contain /build they match black's DEFAULT_EXCLUDE regex.
    touch /build/.git
  '';
```
Not sure if this is a good idea. I noticed this also makes 3 of the 4 currently failing tests pass.

The project root is detected with this function.

https://github.com/psf/black/blob/04fd4432f6c6007e419d7174930569a75ea60fed/src/black/__init__.py#L6272-L6308
