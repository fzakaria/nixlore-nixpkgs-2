From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst-plugins-bad: enable sctp support
Date: Mon, 07 Nov 2022 16:36:51 +0000
Message-ID: <197825.c1305878143@nixpkgs.nixlore.dev>
In-Reply-To: <197825@nixpkgs.nixlore.dev>
References: <197825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197825#issuecomment-1305878143
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your contribution! I've set off a build and looked at the logs and it looks like there's something gone awry on the configure step:

> Message: Using internal libusrsctp

This seems incorrect; it should be using the system one that was added here. Looking further at the aarch64-linux log, it seems that libusrsctp is being built statically, confirming this. 

Logs:

https://logs.nix.ci/?attempt_id=093b9861-5efc-4522-babd-62cb3cd878d8&key=nixos%2Fnixpkgs.197825
