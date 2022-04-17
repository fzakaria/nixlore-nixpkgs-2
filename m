From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Evolution crashes when closing the message compose window
Date: Sun, 17 Apr 2022 03:37:44 +0000
Message-ID: <168939.c1100796262@nixpkgs.nixlore.dev>
In-Reply-To: <168939@nixpkgs.nixlore.dev>
References: <168939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168939#issuecomment-1100796262
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, another OpenGL & WebKit misinteraction. Or it also might be I am running on X.

As a work around, maybe try running with `WEBKIT_DISABLE_COMPOSITING_MODE=1` environment variable?

Looks to me like this bug https://bugs.webkit.org/show_bug.cgi?id=200856, except it is supposed to be fixed. Could you please open a new bug on their issue tracker with a backtrace with debug symbols?

Adding the following to `configuration.nix` should be enough to have them available:

```nix
environment.enableDebugInfo = true;
environment.systemPackages = with pkgs; [
  webkitgtk
  glib
  gtk3
];
```
