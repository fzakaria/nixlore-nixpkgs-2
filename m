From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iwd: Make predictable link naming policy disabling configurable
Date: Mon, 02 Aug 2021 22:25:12 +0000
Message-ID: <131859.c891374838@nixpkgs.nixlore.dev>
In-Reply-To: <131859@nixpkgs.nixlore.dev>
References: <131859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131859#issuecomment-891374838
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I don't think this falls under "Legacy Mode" (thought udev section is sub-section of legacy mode initially).

Intention of this PR is simply to allow disabling udev rules preventing predictable link naming policy from working. But as I went through the article now:

> On systems running the systemd udev at the time of writing there's a race condition affecting the interface renaming by udev. The race is a result of the kernel disallowing interface renames once the interface has been activated (UP) by IWD. IWD and udev may be detecting the new interface simultaneously and timing will decide whether udev will be able to perform the rename or not.

I'm not entirely sure if this PR is a good idea anymore, as it'll provide a footgun for users, and more adventurous can probably do it by themselves.
