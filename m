From: "debarshiray" <debarshiray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toolbox: init at 0.0.99
Date: Sat, 20 Feb 2021 10:00:20 +0000
Message-ID: <110473.c782598672@nixpkgs.nixlore.dev>
In-Reply-To: <110473@nixpkgs.nixlore.dev>
References: <110473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110473#issuecomment-782598672
X-GitHub-Login: debarshiray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like it may need https://github.com/flatpak/flatpak-xdg-utils which we
> don't have packaged, not sure how useful it would be on NixOS or how much
> work it would be to to add/maintain.

Toolbox only requires the `flatpak-spawn` tool from `flatpak-xdg-utils`, and that too only inside the Toolbox container itself. Not on the host operating system.

The idea is to enable using `toolbox(1)` from inside a Toolbox container. eg., `toolbox create` can be called from inside a container. It works by using `flatpak-spawn` inside the container to forward the invocation to the host over D-Bus to the `flatpak-session-helper` service running on the host. The combination of `flatpak-spawn` and `flatpak-session-helper` wires the file descriptors in a way to make it look as if the command ran *as usual*, but in reality it actually ran on the host.

Note:

* This doesn't work (yet?) for rootful Toolbox containers because the session initiated by the likes of `sudo` doesn't have a D-Bus daemon running. So there's no communication channel to set up the host forwarding.

* This isn't a hard requirement. If either `flatpak-spawn` is missing from the Toolbox container, or `flatpak-session-helper` is missing from the host, invoking `toolbox(1)` inside the container will fail. Other than that, things will continue to work as usual.
