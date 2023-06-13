From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/testing: increase systemd device timeout
Date: Tue, 13 Jun 2023 14:32:54 +0000
Message-ID: <219106.c1589437031@nixpkgs.nixlore.dev>
In-Reply-To: <219106@nixpkgs.nixlore.dev>
References: <219106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219106#issuecomment-1589437031
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, I don't know any other way than to just wait long enough.
The default value for DefaultDeviceTimeoutSec is indeed 90s, and I set it to 300s to follow DefaultTimeoutStartSec, as I think it makes sense to keep these two settings in sync.
The 300s value was chosen in #44916 because it matched [the VM's connection timeout at the time](https://github.com/NixOS/nixpkgs/blob/c85748baaffb2ce9532cbc9e928e5304c72f9103/nixos/lib/test-driver/Machine.pm#L251), however there is no longer a timeout since the test driver was rewritten from Perl to Python.
Thus, we could set both settings to 180s or any other value instead, as long as we are sure it's big enough.
