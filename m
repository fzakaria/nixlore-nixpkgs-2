From: "hexchen" <hexchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Option to enable decklink support in ffmpeg-full
Date: Tue, 14 Nov 2023 15:07:36 +0000
Message-ID: <148203.c1810415867@nixpkgs.nixlore.dev>
In-Reply-To: <148203@nixpkgs.nixlore.dev>
References: <148203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148203#issuecomment-1810415867
X-GitHub-Login: hexchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Theoretically, yes; but that would introduce a runtime dependency to the library. On NixOS, that would be fairly easy to do; but on other linux systems it just might not work.

I have just pushed my WIP package for an older version of the decklink SDK (that still matches with nixpkgs until #266285 is merged) at https://github.com/NixOS/nixpkgs/compare/master...hexchen:nixpkgs:pkgs/decklink-sdk; feel free to use that to try and get it working. The SDK is sufficient to get ffmpeg to compile with the decklink option enabled, but unless the decklink shared objects are in the LD_LIBRARY_PATH it'll not work.

I'm working on a patch to the SDK and some of the packaged applications that depend on it to fix that.
