From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turbovnc: init at 2.2.5
Date: Sun, 21 Feb 2021 09:54:35 +0000
Message-ID: <113657.c782830182@nixpkgs.nixlore.dev>
In-Reply-To: <113657@nixpkgs.nixlore.dev>
References: <113657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113657#issuecomment-782830182
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is very good work! Thank you so much for this! I would merge this almost as is, further improvements can always be made.

There is just one thing: The `vncserver` binary doesn't work if xorg.xauth is not in the path. (That's also the case for other vnc servers, such as tightvnc.) Hence you'll need to use something like:

```
wrapProgram $out/bin/vncserver \
      --prefix PATH : ${stdenv.lib.makeBinPath (with xorg; [ xauth ]) }
```

You might also think about adding `twm` on the same line (because this is the default window manager).

Regarding your other question, I believe that `ssh` does need to be in the path for SSH forwarding using the GUI to work. I'm not sure whether we should depend on openssh, however. Firstly, almost anyone has `ssh` in their path, so the issue doesn't actually matter. But secondly, for those who want to abstain from openssh for whatever reason (closure size, preferences for another ssh implementation, ...) we probably should not pull in openssh by force. I'm not sure what's the best solution is.
