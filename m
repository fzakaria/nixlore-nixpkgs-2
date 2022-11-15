From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] crystal: 1.2 -> 1.7
Date: Tue, 15 Nov 2022 13:45:00 +0000
Message-ID: <195606.c1315330760@nixpkgs.nixlore.dev>
In-Reply-To: <195606@nixpkgs.nixlore.dev>
References: <195606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195606#issuecomment-1315330760
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for pushing this.

Looks like some failed depending pkgs need updates or pinning to 1.2.

~Also I'm pretty sure invidious from current master will fail at runtime if crystal >= v1.5~. ~I was out of date on this, looks like invidious [official releases are on 1.5](https://github.com/iv-org/invidious/blob/09942dee6621e7047a63dffcc61b3bbf78cef2c6/.github/workflows/container-release.yml#L30) and [CI testing against 1.6](https://github.com/iv-org/invidious/blob/09942dee6621e7047a63dffcc61b3bbf78cef2c6/.github/workflows/ci.yml#L44) so they might be okay as-is or need to use 1.5 at worst. If I can free the time I'll try testing them against this in the next day or so.~

Update: Invidious Tested.

* Invidious from current nixpkgs/master configured via nixos module
* Crystal 1.6.2 (default) from this PR added via overlay

Result: Invidious works great with this as-is. 🎉 Sign-up, login, subscriptions, trending, video viewing all work without error, and upgrading to this version from 1.2 finally cleans up some nasty log noise about unhandled SSL ctrl codes that's been a problem for ages. Ship it! ...at least when the other stuff is fixed! 😃

---

Result of `nixpkgs-review pr 195606` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- ameba
- mint
- scry

  13 packages built:

- crystal (crystal_1_6)
- crystal2nix
- crystal_1_0
- crystal_1_1
- crystal_1_2
- crystal_1_5
- icr
- invidious
- kakoune-cr
- lucky-cli
- oq
- shards (shards_0_17)
- thicket

---
```
error: builder for '/nix/store/ycj6wir2c4gnbr0ia7n9j135lnc9apqs-scry-0.9.1.drv' failed with exit code 1;
       >  45 | exit(status, ex)
       >       ^---
       > Error: no overload matches 'Crystal.exit' with types Int32, (Exception | Nil)

error: builder for '/nix/store/wcvj565wm22lc9fz8xi4jg2ynn0a1p7w-mint-0.15.1.drv' failed with exit code 1;
       > In lib/kemal/src/kemal/static_file_handler.cr:55:25
       >  55 | last_modified = modification_time(file_path)
       >                       ^----------------
       > Error: undefined method 'modification_time' for Kemal::StaticFileHandler
 
error: builder for '/nix/store/v166ypiz7xh5hig1p0v7aqzw8h2annfz-ameba-1.0.1.drv' failed with exit code 2;
       > /nix/store/039g378vc3pc3dvi9dzdlrd0i4q93qwf-binutils-2.39/bin/ld: _main.o: in function `finalize':
       > /nix/store/5hpxpml8pjwizcixbdjzkrzkhcgmzban-crystal-1.6.2-lib/crystal/openssl/digest.cr:38: undefined reference to `EVP_MD_CTX_destroy'
```
