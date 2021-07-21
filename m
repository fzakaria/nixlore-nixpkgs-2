From: "jficz" <jficz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pipewire doesn't see Intel HD audio Alsa PCM devices
Date: Wed, 21 Jul 2021 20:41:58 +0000
Message-ID: <130970.c884485690@nixpkgs.nixlore.dev>
In-Reply-To: <130970@nixpkgs.nixlore.dev>
References: <130970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130970#issuecomment-884485690
X-GitHub-Login: jficz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just found upstream issue [number 1437](https://gitlab.freedesktop.org/pipewire/pipewire/-/issues/1437) which looks very much like mine. 

I've tried to compile pipewire v0.3.32 and the master via an overlay but it never compiled for me. Same error in both cases:
```
error[E0412]: cannot find type `spa_thread` in this scope
 --> /build/source/target/x86_64-unknown-linux-gnu/release/build/pipewire-sys-f577cfee2001b6f9/out/bindings.rs:5:208829
  |
5 | ..._get_thread (loop_ : * mut pw_data_loop) -> * mut spa_thread ; } extern "C" { # [doc = " invoke func in the context of the thread or i...
  |                                                      ^^^^^^^^^^ not found in this scope
```

Unfortunately I don't know how to fix that.

This is the overlay I used:
```
self: super:
{
  pipewire = super.pipewire.overrideAttrs ( oldAttrs: rec {
    pname = "pipewire";
    version = "0.3.32";

    src = super.fetchFromGitLab {
      domain = "gitlab.freedesktop.org";
      owner = "pipewire";
      repo = "pipewire";
      rev = "0.3.32";
      sha256 = "0f5hkypiy1qjqj3frzz128668hzbi0fqmj0j21z7rp51y62dapnp";
    };

  });
}
```
