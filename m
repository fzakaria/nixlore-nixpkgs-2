From: "gkleen" <gkleen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrony: update sandboxing options
Date: Sat, 14 Jan 2023 14:36:55 +0000
Message-ID: <208751.c1382755671@nixpkgs.nixlore.dev>
In-Reply-To: <208751@nixpkgs.nixlore.dev>
References: <208751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208751#issuecomment-1382755671
X-GitHub-Login: gkleen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Specifying both `PrivateDevices = true`, and `DeviceAllow` and `DevicePolicy` makes little sense IMO.

In particular the settings for `DeviceAllow` seem to be intended here to allow access to PTP devices; those device nodes aren't created when systemd creates a private `/dev` hierarchy due to `PrivateDevices = true`, though.  
This broke my use of `ptp_kvm` in a qemu guest.

As a temporary fix: `systemd.services.chronyd.serviceConfig.PrivateDevices = mkForce false;`
