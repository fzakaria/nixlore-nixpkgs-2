From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neomutt: 20211022 -> 20211029
Date: Fri, 29 Oct 2021 17:45:04 +0000
Message-ID: <143641.c954930431@nixpkgs.nixlore.dev>
In-Reply-To: <143641@nixpkgs.nixlore.dev>
References: <143641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143641#issuecomment-954930431
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just built a FOD with the "new" hash and diffed the store-paths:

```
→ diffoscope /nix/store/i64fs15p9nn99z0qnvhlwpli2dbrgzbz-source /nix/store/5srqfyv69ca3wa7f4l5if6vgcpvdp6bf-source                                                                                     [041c9266f22]
e |#######################################################################################################################################################          |   94%  …logging/log_queue_save.c  ETA:  0:00:00--- /nix/store/i64fs15p9nn99z0qnvhlwpli2dbrgzbz-source
+++ /nix/store/5srqfyv69ca3wa7f4l5if6vgcpvdp6bf-source
│   --- /nix/store/i64fs15p9nn99z0qnvhlwpli2dbrgzbz-source/address
├── +++ /nix/store/5srqfyv69ca3wa7f4l5if6vgcpvdp6bf-source/address
│ │   --- /nix/store/i64fs15p9nn99z0qnvhlwpli2dbrgzbz-source/address/address.c
│ ├── +++ /nix/store/5srqfyv69ca3wa7f4l5if6vgcpvdp6bf-source/address/address.c
│ │ @@ -1406,24 +1406,25 @@
│ │   */
│ │  void mutt_addrlist_dedupe(struct AddressList *al)
│ │  {
│ │    if (!al)
│ │      return;
│ │
│ │    struct Address *a = NULL;
│ │ -  TAILQ_FOREACH(a, al, entries)
│ │ +  struct Address *tmp = NULL;
│ │ +  TAILQ_FOREACH_SAFE(a, al, entries, tmp)
│ │    {
│ │      if (a->mailbox)
│ │      {
│ │        struct Address *a2 = TAILQ_NEXT(a, entries);
│ │ -      struct Address *tmp = NULL;
│ │
│ │        if (a2)
│ │        {
│ │ -        TAILQ_FOREACH_FROM_SAFE(a2, al, entries, tmp)
│ │ +        struct Address *tmp2 = NULL;
│ │ +        TAILQ_FOREACH_FROM_SAFE(a2, al, entries, tmp2)
│ │          {
│ │            if (a2->mailbox && mutt_istr_equal(a->mailbox, a2->mailbox))
│ │            {
│ │              mutt_debug(LL_DEBUG2, "Removing %s\n", a2->mailbox);
│ │              TAILQ_REMOVE(al, a2, entries);
│ │              mutt_addr_free(&a2);
│ │            }
│ │ ├── stat {}
│ │ │ @@ -1,7 +1,7 @@
│ │ │
│ │ │ -  Size: 37260     	Blocks: 74         IO Block: 37376  regular file
│ │ │ +  Size: 37304     	Blocks: 74         IO Block: 37376  regular file
│ │ │  Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/    root)
│ │ │
│ │ │  Modify: 1970-01-01 00:00:01.000000000 +0000
```

This is essentially https://github.com/neomutt/neomutt/commit/322e0dda487e2923ec36b109bd9d475b025689ce. Interestingly, it got reverted right after the release: https://github.com/neomutt/neomutt/commit/4242a31313e0b600693215c01047bbda8a6dd25a :thinking: 

Any idea what this could be about?
