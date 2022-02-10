From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox does not take advantage of hardware acceleration even when aviable
Date: Thu, 10 Feb 2022 17:00:32 +0000
Message-ID: <157061.c1035168081@nixpkgs.nixlore.dev>
In-Reply-To: <157061@nixpkgs.nixlore.dev>
References: <157061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157061#issuecomment-1035168081
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I'm using intel's vaapi and the only settings I had to change to get firefox video hardware acceleration were:
```
"media.hardware-video-decoding.enabled" = true;
"media.hardware-video-decoding.force-enabled" = true;
```

Work on wayland, with both `firefox` and `firefox-bin`.
Checked with `MOZ_LOG="PlatformDecoderModule:5" firefox`.
