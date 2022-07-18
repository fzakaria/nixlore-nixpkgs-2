From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager doesn't start up automatically when NetworkManager-wait-online is disabled
Date: Mon, 18 Jul 2022 08:12:20 +0000
Message-ID: <181237.c1186898680@nixpkgs.nixlore.dev>
In-Reply-To: <181237@nixpkgs.nixlore.dev>
References: <181237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181237#issuecomment-1186898680
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is realted, but `network-local-commands.service` also fails on my machines with the following error (`journalctl -x` output):

```
Jul 18 10:05:21 schwarzbaer systemd[1]: network-local-commands.service: Bound to unit network-setup.service, but unit isn't active.
Jul 18 10:05:21 schwarzbaer systemd[1]: Dependency failed for Extra networking commands..
░░ Subject: A start job for unit network-local-commands.service has failed
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░
░░ A start job for unit network-local-commands.service has finished with a failure.
░░
░░ The job identifier is 91 and the job result is dependency.
```

It may be related to https://github.com/NixOS/nixpkgs/commit/ec00b4bb1186719bbee30a89ca7f519c30001abd, see https://github.com/NixOS/nixpkgs/pull/179163, but I do not know.
