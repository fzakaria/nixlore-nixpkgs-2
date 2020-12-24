From: "holymonson" <holymonson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update macOS SDK
Date: Thu, 24 Dec 2020 09:43:51 +0000
Message-ID: <101229.c750826600@nixpkgs.nixlore.dev>
In-Reply-To: <101229@nixpkgs.nixlore.dev>
References: <101229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101229#issuecomment-750826600
X-GitHub-Login: holymonson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm building webkitgtk and find it requires 4 backport of macos system headers. (Related #106818 #107189)
```
    # FIXME: remove below patch after libproc.h update to 10.12 or above
    ./fix-WTF-headers.patch
    # FIXME: remove below patch after Libsystem-osx update to 10.14 or above
    ./fix-CommonCrypto-headers.patch
    # FIXME: remove below patch after Libsystem-osx update to 10.15 or above
    ./fix-qos-headers.patch
    # FIXME: remove below patch after Libsystem-osx update to 11.1 or above
    ./backport-MSG_NOSIGNAL-in-socket_h.patch
```

I'm surprised that we are stuck on an outdated SDK so long (FYI, homebrew will drop support on EOL versions immediately). Since Nix is so good at version management and overwriting, why don't we offer higher SDKs that some packages could depend on? (Of course, base packages should always depend on the lowest one). So here is several choices:
1. Update to SDK 10.14, and do nothing on higher SDK. For packages requiring higher SDKs, backport on their own.
2. Provide several versions of higher SDK that packages could explicitly demand. We may need a variable like `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM` to allow low macOS to use high SDK.
3. Split the whole SDK into independent libraries (and keep a lowest SDK), so packages could demand their necessary ones.

I know maintainers are busy dealing with Apple Silicon, but this issue deserves more attention. Thanks.
