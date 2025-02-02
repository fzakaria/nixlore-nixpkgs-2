From: "tecosaur" <tecosaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request - Kopia
Date: Sun, 02 Feb 2025 05:00:21 +0000
Message-ID: <163024.c2629243824@nixpkgs.nixlore.dev>
In-Reply-To: <163024@nixpkgs.nixlore.dev>
References: <163024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163024#issuecomment-2629243824
X-GitHub-Login: tecosaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I took a quick look, looks promising!

Thanks! I think it's got a fair bit more work to go though, I'm using the current restic module as a reference.

> Are the occurences of authelia in above code a copy-paste mistake?

Yup, I wasn't sure how to support different backup setups/schedules well, and I remembered that the authelia module used an `instances` approach, so I've been doing some copy-pasting from that.

> regarding the first question, I assume it's related to this: https://github.com/kopia/kopia/issues/4208
> TL;DR: Doing a BTRFS/ZFS/etc. snapshot, then running kopia snapshot on that to avoid torn reads.

Exactly that, what I hope the NixOS module will be is a turnkey "it just works" solution, and on a filesystem that's actively in use, there are only two ways to avoid torn writes:
- Shutting down any processes that do non-atomic writes for the duration of the backup
- Operating on a frozen copy of the filesystem at a single instant in time (snapshot)

It would be great if Kopia automatically did this on snapshot-supporting filesystems, but until then this shell-script approach seems viable (needs testing though: for permissions and `btrfs` being on `PATH` etc.).

> @tecosaur Looks good! I'm personally not sure whether specifying kopiaPolicyType fully is the right way to go; wouldn't that require the module to stay in lock-step with new options added to kopia upstream?

It could be trimmed down to a most common subset, I just like things being typed. It is freeform submodule, so you can add config keys that aren't explicitly typed.
