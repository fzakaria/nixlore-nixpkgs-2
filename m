From: "NiklasGollenstede" <NiklasGollenstede@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/services/backup/syncoid: add per-command user option
Date: Mon, 09 Oct 2023 12:05:36 +0000
Message-ID: <208121.c1752884305@nixpkgs.nixlore.dev>
In-Reply-To: <208121@nixpkgs.nixlore.dev>
References: <208121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208121#issuecomment-1752884305
X-GitHub-Login: NiklasGollenstede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mostly for the general security and system administration principle of least privilege. Ideally, we would never run any service as root without restrictions, but instead run every service with the minimum set of privileges required to execute it.

In case of syncoid, we do that using an unprivileged (normal) user with just enough ZFS permissions delegated on exactly the datasets it needs.

Syncoid specifically does a whole lot of shell command crafting. I would not at all be confident that maliciously named datasets or snapshots (e.g., created by non-root users as children of a dataset they got delegated permissions in) can't make syncoid run unintended ZFS commands, or even arbitrary shell commands. We do neither want that to run as root, nor with ZFS permissions do do stuff the intended command does not require.

---

Ah. I think I misunderstood your question. You are asking why we remove the ZFS permissions after the service finishes.

We don't want every syncoid command to also have the permissions of every other syncoid command (for the reasons stated above).
I suppose that with a dedicated, per-command user, there is fairly litte point in removing the permissions, other than "it's cleaner". Our intention is not to delegate to that user, but to delegate to the service/command, so the implementation should reflect that.
