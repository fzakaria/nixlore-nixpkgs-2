From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: fix listenOptions
Date: Tue, 13 Sep 2022 08:40:55 +0000
Message-ID: <188498.c1245087496@nixpkgs.nixlore.dev>
In-Reply-To: <188498@nixpkgs.nixlore.dev>
References: <188498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188498#issuecomment-1245087496
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This already works as intended. Same as upstream, we use systemd socket activation. Docker doesn't manage its own sockets at that point. The comment for `listenOptions` explains how to configure it.

See https://docs.docker.com/engine/reference/commandline/dockerd/ and links therein for a deeper explanation.

> On Systemd based systems, you can communicate with the daemon via [Systemd socket activation](https://0pointer.de/blog/projects/socket-activation.html), use dockerd -H fd://. Using fd:// will work perfectly for most setups but you can also specify individual sockets: dockerd -H fd://3. If the specified socket activated files aren’t found, then Docker will exit. You can find examples of using Systemd socket activation with Docker and Systemd in the [Docker source tree](https://github.com/docker/docker/tree/master/contrib/init/systemd/).
