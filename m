From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Call for help: build failure: tensorflow
Date: Sat, 19 Aug 2023 20:29:16 +0000
Message-ID: <250245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250245
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tensorflow is not failing on `unstable` yet, but it is on [`staging-next`](https://github.com/NixOS/nixpkgs/pull/248496), and we need your help to fix it. The gist is that protobuf and abseil were updated in https://github.com/NixOS/nixpkgs/pull/244539, and a good amount of effort (https://github.com/NixOS/nixpkgs/pull/248231, https://github.com/NixOS/nixpkgs/pull/248306, https://github.com/NixOS/nixpkgs/pull/248532, https://github.com/NixOS/nixpkgs/pull/248536, https://github.com/NixOS/nixpkgs/pull/249420, https://github.com/NixOS/nixpkgs/pull/249692, https://github.com/NixOS/nixpkgs/pull/249752, https://github.com/NixOS/nixpkgs/pull/249883, https://github.com/NixOS/nixpkgs/pull/249995, https://github.com/NixOS/nixpkgs/pull/250193, https://github.com/NixOS/nixpkgs/pull/248496/commits/d90b1cd83c2b7052a2e00bf2138cc052c34715ac) has gone into either fixing or pinning protobuf to fix various packages. A couple of us have tried with tensorflow (pinning and fixing) and have not been successful.

### Build log

```
/nix/store/1z4w76wz18jajq9r8p18li7ixq4y3ggk-protobuf-3.23.4/include/google/protobuf/port_def.inc:219:15: error: static assertion failed: Protobuf only supports Abseil version 20230125.3 and newer.
  219 | static_assert(PROTOBUF_ABSL_MIN(20230125, 3),
      |               ^~~~~~~~~~~~~~~~~
```

https://hydra.nixos.org/build/231981394/nixlog/1
https://hydra.nixos.org/build/231934096/nixlog/2

### Additional context

Some ideas:

1. Update tensorflow to the latest version and hope it fixes this or gets closer to it?
2. Pin protobuf somehow? (How do we make sure nothing else in the closure brings in a newer version?)
3. Update abseil somehow? (https://github.com/tensorflow/tensorflow/commit/ad938db0da16d00d7f14da3de2a4abb97b1bc340 is a template though that change is confusing, and I don't think it updates it enough, https://github.com/tensorflow/tensorflow/pull/61582 looks incomplete) 

### Notify maintainers

Looking for someone who is invested and more knowledgeable about this package to please help out. Tagging a couple of folks who I've seen involved with tensorflow on GitHub or Discourse: @abbradar @samuela @risicle @Minnozz @SomeoneSerge @NixOS/cuda-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/250245
