From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ephemeral rootfs setup: root user doesn't get password set
Date: Tue, 03 Jan 2023 17:32:23 +0000
Message-ID: <208766.c1370042818@nixpkgs.nixlore.dev>
In-Reply-To: <208766@nixpkgs.nixlore.dev>
References: <208766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208766#issuecomment-1370042818
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha, I've found out why my main machine doesn't appear to have the problem: The *second* time the activation script is run, it fixes itself due to the root user already existing in /etc/shadow. So on my main machine, since I've run a rebuild since my last boot, it works.

You can show this with my `tmpvm.nix` above by starting the vm a second time without deleting `nixos.qcow2`. On the second boot you can log in.
