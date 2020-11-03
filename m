From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: Fix build with glibc 2.32
Date: Tue, 03 Nov 2020 06:57:47 +0000
Message-ID: <101551.c720940539@nixpkgs.nixlore.dev>
In-Reply-To: <101551@nixpkgs.nixlore.dev>
References: <101551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101551#issuecomment-720940539
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@moben Hi! Welcome! And thank you for your contribution!

Your commit looks good to me, though I will just mention in passing that you could have used fetchpatch too, like:

```
  patches = [
      [...]
      (fetchpatch {
        url = "https://github.com/NixOS/nixpkgs/pull/101551.patch";
        sha256 = "0bnapsbzkxv28w9gbiyz06na34456sffrvar4xfch9giz38pcx3f";
      })
  ]
```

Sometimes this can make the provenance and reasoning of a patch more visible.
In lieu of that, or even in addition: It's often helpful to attach a comment near the patch with a very short description of why it's there.

This is fine though, and I'll just run through the tests before merging. Thanks again!
