From: "tyler274" <tyler274@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncoid: unable to destroy snapshots
Date: Sat, 25 Feb 2023 06:22:51 +0000
Message-ID: <216614.c1445009160@nixpkgs.nixlore.dev>
In-Reply-To: <216614@nixpkgs.nixlore.dev>
References: <216614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216614#issuecomment-1445009160
X-GitHub-Login: tyler274
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The compression permission is for on disk compression.

By default Syncoid will send a decrypted stream that it compresses with a
cli tool (lz, zstd, etc).

The stream is then decompressed on the other end with the same tool before
being fed to `ZFS receive`.

Right now I still haven't gotten raw encrypted streams to send, despite
setting the option in my Syncoid config. The dataset on the receiving end
is plaintext, and it's compression settings are whatever I configured the
destination pool to have at that point.

On Sat, Feb 25, 2023, 07:18 Aidan Gauland ***@***.***> wrote:

> It seems the minimum permissions I need to set are,
>
>    - mount
>    - hold
>    - send
>    - snapshot
>    - destroy
>    For both localSourceAllow and localTargetAllow. Even though I am
>    sending raw compressed and encrypted datasets, I don't seem to need either
>    change-key or compression.
>
> I want to hear from the maintainer of this NixOS module before submitting
> a PR for any changes to the defaults.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/216614#issuecomment-1445008548>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AA7UPAYUVWRLHD75VNSET6LWZGP3HANCNFSM6AAAAAAU53ZRXI>
> .
> You are receiving this because you commented.Message ID:
> ***@***.***>
>
