From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/captive-browser: drop setcap wrapper for captive-browser
Date: Thu, 10 Aug 2023 11:46:58 +0000
Message-ID: <248131.c1673067867@nixpkgs.nixlore.dev>
In-Reply-To: <248131@nixpkgs.nixlore.dev>
References: <248131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248131#issuecomment-1673067867
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a brief discussion @lheckemann and I came to the conclusion that said VRF use-cases that still require elevated privileges, don't apply here: the only case where you'd need that is to escape a VRF. However, it's supposed to work the other way round: you start captive-browser and captive-browser does a SO_BINDTODEVICE against the VRF. When starting captive-browser in a VRF already, there's no need to bind to the VRF again.

Regarding the kernel support: IMHO the wrapper should only be added when using an older kernel. captive-browser doesn't drop capabilities[1], so when it's avoidable we shouldn't set capabilities. Instead, I'd let this depend on which kernel is used on the OS, the module is deployed to.

[1] https://github.com/FiloSottile/captive-browser/blob/08450562e58bf9564ee98ad64ef7b2800e53338f/bind_device_linux.go#L11-L14
