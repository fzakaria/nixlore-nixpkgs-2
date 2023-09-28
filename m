From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: allow udev-trigger to run on lxd containers with nesting
Date: Thu, 28 Sep 2023 17:52:59 +0000
Message-ID: <255116.c1739771543@nixpkgs.nixlore.dev>
In-Reply-To: <255116@nixpkgs.nixlore.dev>
References: <255116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255116#issuecomment-1739771543
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

likely that the lxc module is not loaded by default, so its options are unavailable. one fix would be to move the options to some always-loaded module, another would be to move the additional if for that service into the lxd module (systemd.additionalUpstreamSystemUnits)
