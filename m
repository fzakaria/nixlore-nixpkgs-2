From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: patch runtime dlopen calls
Date: Mon, 04 Jan 2021 13:35:28 +0000
Message-ID: <108032.c753978205@nixpkgs.nixlore.dev>
In-Reply-To: <108032@nixpkgs.nixlore.dev>
References: <108032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108032#issuecomment-753978205
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 05:11 04.01.21, Florian Klink wrote:
> Making this overridable was discussed in https://github.com/NixOS/nixpkgs/pull/108032#discussion_r550501341, but left out for now. We could expose this somehow, and graphical systems could possibly pass in another `systemd.package`.

We might even allow for runtime detection explicitly in some case. I
could imagine some of the features to be runtime discoverable by
pointing them at /run/current-system/systemd/extra-libs (or something
like that). This would still make the location explicit and NixOS would
still have full control over the used shared libraries.

I could really see this happening and I wouldn't mind it being that way.
As long as we are not relying on LD_LIBRARY_PATH etc.. during runtime.
The daemon might be executed in a different environment than your
`systemctl` or `journalctl` invocations thus having a well defined
location for those sounds sane.

I would probably *not* want this in a systemctl that is shipped for
users of just nixpkgs on e.g. Debian. There you probably want the
explict dependency (as introduced in this PR) to not accidentially mix
it with system libs or being required to create "weird"
/run/current-system/… directories.
