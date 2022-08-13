From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyqt5 build on darwin-aarch64
Date: Sat, 13 Aug 2022 22:25:03 +0000
Message-ID: <186489.c1214232760@nixpkgs.nixlore.dev>
In-Reply-To: <186489@nixpkgs.nixlore.dev>
References: <186489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186489#issuecomment-1214232760
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW sip doesn't seem to have a good understanding of wheel names, and I bet 100% it's in fact the issue here. I went through a very similar issue for the Linux aarch64 wheels.

There is no such thing as arm64 on macOS prior to 11 so I think the wheel should be renamed to `cp37-abi3-macosx_11_0_arm64`. But I'm not sure where to hook that in. I ended up patching sip itself but that's kind of an exhausting experience.
