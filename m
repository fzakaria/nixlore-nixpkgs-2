From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mullvad-vpn: add binaries to PATH for GUI launcher script
Date: Mon, 20 Feb 2023 11:22:42 +0000
Message-ID: <217167.c1436785929@nixpkgs.nixlore.dev>
In-Reply-To: <217167@nixpkgs.nixlore.dev>
References: <217167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217167#issuecomment-1436785929
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An other possibility would be to add coreutils to the PATH in `wrapProgram`

```
    wrapProgram $out/bin/mullvad-vpn \
      --set MULLVAD_DISABLE_UPDATE_NOTIFICATION 1 \
      --prefix PATH : ${lib.makeBinPath [ coreutils ]}
```

What do you think?
