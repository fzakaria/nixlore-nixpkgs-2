From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: package k3s-killall.sh script
Date: Sun, 24 Oct 2021 01:20:20 +0000
Message-ID: <98090.c950242315@nixpkgs.nixlore.dev>
In-Reply-To: <98090@nixpkgs.nixlore.dev>
References: <98090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98090#issuecomment-950242315
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure that putting it in ExecStop gives us the right result.

It's sometimes desirable for resources to keep running when k3s is stopped, most notably it's usually desirable for kubernetes pods and networking to keep working during a k3s upgrade, during which the service is stopped and started.

The killall script expresses the intent that it's desired for all that stuff to go away, but `systemctl stop k3s` doesn't by itself.
