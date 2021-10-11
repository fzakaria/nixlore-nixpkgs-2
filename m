From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman machine VM fails to start on MacOS due to gvproxy runtime path resolution
Date: Mon, 11 Oct 2021 23:19:15 +0000
Message-ID: <141041.c940512591@nixpkgs.nixlore.dev>
In-Reply-To: <141041@nixpkgs.nixlore.dev>
References: <141041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141041#issuecomment-940512591
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ... build-time configurable. I believe that would have worked quite well for nix. Sadly (for us), they went with runtime.

Buildtime or runtime via a envvar/flag that we could wrap.

Managing `containers.conf` on darwin the same as we do on linux doesn't really seem like a viable option as it would make the file read-only and `podman machine` needs it writeable to set VM config, etc. It would also have to be done via an "external" project, `nix-darwin` (assuming `/etc/containers` works on darwin?) or `home-manager`. 

> Am I correct to understand that you're referring to what ends up in ...

Yes, I think there may also have been more than one path per VM written to either `~/.config/containers` or `~/.local/share/containers`.
