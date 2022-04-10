From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-cryptsetup is broken when used with tpm2
Date: Sun, 10 Apr 2022 11:20:30 +0000
Message-ID: <167994.c1094249369@nixpkgs.nixlore.dev>
In-Reply-To: <167994@nixpkgs.nixlore.dev>
References: <167994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167994#issuecomment-1094249369
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the `libcryptsetup` interface is to blame here. `libcryptsetup-token-systemd-tpm2.so` is shipped by systemd, and is using the

```
crypt_token_load_external(struct crypt_device *cd, const char *name, struct crypt_token_handler_internal *ret)
```

interface in `cryptsetup/lib/luks2/luks2_token.c`.

Instead of accepting a path to the `.so` file, it asks for a name, and assembles the path of the library to load on its own:

```
r = snprintf(buf, sizeof(buf), "%s/libcryptsetup-token-%s.so", crypt_token_external_path(), name);
```

`crypt_token_external_path()` returns `EXTERNAL_LUKS2_TOKENS_PATH`, which is a constant that can be set in `cryptsetup` configure phase.

On NixOS, this is a problem. Due to `cryptsetup` being a build dependency of a systemd with cryptsetup, so we can't bake in the path to systemd binaries. We could probably hardcode some imperative `/run/cryptsetup-modules` path which we populate, but that's messy, and might be problematic during initrd boot.

Ideally, the `crypt_token_load_external` interface would look different (or there would be a similar function), accepting a fully qualified path to the library to load. Another option would be a function to effectively alter the path `crypt_token_load_external` looks from, so systemd could call this with the dirname before loading the library.
