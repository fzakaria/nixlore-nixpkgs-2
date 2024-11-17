From: "alienman5k" <alienman5k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Disable test timeouts in meson check globally
Date: Sun, 17 Nov 2024 00:43:53 +0000
Message-ID: <247024.c2480872096@nixpkgs.nixlore.dev>
In-Reply-To: <247024@nixpkgs.nixlore.dev>
References: <247024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247024#issuecomment-2480872096
X-GitHub-Login: alienman5k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just in case anyone still facing this issue, to me instructions were not clear, but I assumed that the settings described above had to be set in an overlay, so below is my snippet:

 ```
final: prev: {
  p11-kit = prev.p11-kit.overrideAttrs (oldAttrs: {
    mesonCheckFlags = oldAttrs.mesonCheckFlags or [] ++ [ 
      "--timeout-multiplier" "0" 
    ];
  });
}
```
