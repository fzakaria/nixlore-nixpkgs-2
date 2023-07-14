From: "Enter-tainer" <Enter-tainer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.mgt19937.typst-preview: 0.6.0 -> 0.6.1
Date: Fri, 14 Jul 2023 00:34:32 +0000
Message-ID: <243232.c1635091091@nixpkgs.nixlore.dev>
In-Reply-To: <243232@nixpkgs.nixlore.dev>
References: <243232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243232#issuecomment-1635091091
X-GitHub-Login: Enter-tainer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cool! 

I've heard of that typst-ws binary shipped within the vsix bundle would not working on nixos for some reason(dyn lib path, etc). I guess that your X problem is to make typst-ws working on nixos. I once took a look at rust-analyzer and I found that when it detects nixos, elfpatch would be called to patch the binary to make it work on nixos.

For another perspective, typst-ws itself does't do anything meanful if used without the extension. And it is designed for internal use.(or, it isn't carefully designed for external use). It mainly starts several http/ws server and waits for vscode connects to it. Then it watches on the typst source file and sends relevant data to through the ws connection. So if no one connects to it, it will not do anything.

I'd prefer implementing rust-analyzer-like elfpatch logic in the extension itself if the intention is to make it work on nixos. And I will do that. I will also take a look at this pr. Many thanks for your work!
