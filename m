From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ddclient preventing systemd Bootup finish
Date: Sat, 17 Sep 2022 11:27:32 +0000
Message-ID: <191105.c1250054072@nixpkgs.nixlore.dev>
In-Reply-To: <191105@nixpkgs.nixlore.dev>
References: <191105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191105#issuecomment-1250054072
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It occurred to me that I was instructing ddclient to run as a daemon, but the systemd service already has an instruction to rerun the command on timer. So I removed the daemon line, and the issue went away. Now it is no longer hanging the boot sequence. May I suggest to make a note in the documentation for others, don't run ddclient as a daemon. Thank you

    # daemon=1800
