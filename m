From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Phosh does not start g-s-d
Date: Thu, 20 May 2021 11:42:37 +0000
Message-ID: <123735.c845017741@nixpkgs.nixlore.dev>
In-Reply-To: <123735@nixpkgs.nixlore.dev>
References: <123735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123735#issuecomment-845017741
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it would have to be a user service.

And unless gnome-session is informed that phosh supports systemd, it will continue using the session file. So if you want the service to be used, you will have to start it manually using `systemctl start --user phosh`.

I am not sure what exactly it would take, here is a [blog post describing the transition](https://blogs.gnome.org/benzea/2019/10/01/gnome-3-34-is-now-managed-using-systemd/) and a [MR](https://gitlab.gnome.org/GNOME/gnome-session/-/merge_requests/13). I also asked at the [Phosh channel](https://matrix.to/#/#phosh:talk.puri.sm).
