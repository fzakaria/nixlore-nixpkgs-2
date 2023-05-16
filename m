From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: udev-worker nvidia process failing on unstable
Date: Tue, 16 May 2023 20:37:13 +0000
Message-ID: <232286.c1550326204@nixpkgs.nixlore.dev>
In-Reply-To: <232286@nixpkgs.nixlore.dev>
References: <232286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232286#issuecomment-1550326204
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> found out the udev-worker process keeps failing.

The udev rules have a tendency to cause errors early during startup, but then complete successfully once the gpu gets bound to the driver. So unless that error keeps happening your issue lies elsewhere.

Try and see if the device file `/dev/nvidia0` exists. If it does then the udev rules worked as intended.
