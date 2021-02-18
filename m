From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: stop reading from /etc/systemd-mutable
Date: Thu, 18 Feb 2021 11:09:30 +0000
Message-ID: <112891.c781267234@nixpkgs.nixlore.dev>
In-Reply-To: <112891@nixpkgs.nixlore.dev>
References: <112891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112891#issuecomment-781267234
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering the :+1:'s and approvals of recent systemd maintainers, let's merge this.

As previously elaborated, that path is nowhere documented, there's nothing in nixpkgs using it, and considering that systemd is also what all our nix-built packages link to, it shouldn't be there.

As expressed in the comments, using `/run/systemd/system` (and a serialization script on bootup) should make this relatively easy for tools to adapt (and could even unify code with non-NixOS distributions).

If it's really not possible/too complicated to use that path, Dysnomia or other "imperative process management" tools could maintain their own flavor of systemd, and set it via `systemd.package`.
