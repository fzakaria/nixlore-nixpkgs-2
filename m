From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtkit: reduce logging
Date: Tue, 15 Aug 2023 14:18:46 +0000
Message-ID: <247054.c1679012848@nixpkgs.nixlore.dev>
In-Reply-To: <247054@nixpkgs.nixlore.dev>
References: <247054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247054#issuecomment-1679012848
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested with overlay
```nix
rtkit = super.rtkit.overrideAttrs (previousAttrs: {
  patches = (previousAttrs.patches or [ ]) ++ [
    (super.fetchpatch {
      name = "rtkit-daemon-dont-log-debug-messages-by-default.patch";
      url = "https://github.com/heftig/rtkit/pull/33/commits/ad649ee491ed1a41537774ad11564a208e598a09.patch";
      sha256 = "sha256-p+MdJVMv58rFd1uc1UFKtq83RquDSFZ3M6YfaBU12UU=";
    })
  ];
});
```

and there's no debug messages

stopping the service and running `sudo /nix/store/pkrajd5mb0yra9f8l1bki2d740qsmv0c-rtkit-0.13/libexec/rtkit-daemon --debug`
and now there's debug messages
