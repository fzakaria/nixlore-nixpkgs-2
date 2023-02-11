From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Android Studio can't run emulators
Date: Sat, 11 Feb 2023 02:21:21 +0000
Message-ID: <214817.c1426575827@nixpkgs.nixlore.dev>
In-Reply-To: <214817@nixpkgs.nixlore.dev>
References: <214817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214817#issuecomment-1426575827
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yswtrue  sadly error from android studio is missleading

this happens when android studio cant access kvm device, this has happened to me in the past when i was using 
`systemd.enableUnifiedCgroupHierarchy = true`

so I'd start by checking you permissions to `/dev/kvm` and see if in your configuration nothing else is using kvm device

if /dev/kvm device is missing check for intel_kvm or amd_kvm kernel modules ( depending on your hardware )
