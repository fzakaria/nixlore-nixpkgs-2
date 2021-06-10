From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podman: 3.1.2 -> 3.2.1
Date: Thu, 10 Jun 2021 02:11:11 +0000
Message-ID: <125598.c858225471@nixpkgs.nixlore.dev>
In-Reply-To: <125598@nixpkgs.nixlore.dev>
References: <125598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125598#issuecomment-858225471
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I should have looked at the logs sooner. I'd assumed the test failure was the same as the seccomp problem I ran into trying podman manually but it's a different error.

```
tar cv --files-from /dev/null | podman import - scratchimg
Getting image source signatures
Copying blob 84ff92691f90 .
Error: Error reading blob sha256:84ff92691f909a05b224e1c56abb4864f01b4f8e3c854e4bb4c7baf1d3f6d652: Digest did not match, expected sha256:84ff92691f909a05b224e1c56abb4864f01b4f8e3c854e4bb4c7baf1d3f6d652, got sha256:e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855
```

```
> podman system prune -af && tar cv --files-from /dev/null | podman import - scratchimg
Deleted Images
Total reclaimed space: 0B
Getting image source signatures
Copying blob 84ff92691f90 .
Error: Error reading blob sha256:84ff92691f909a05b224e1c56abb4864f01b4f8e3c854e4bb4c7baf1d3f6d652: Digest did not match, expected sha256:84ff92691f909a05b224e1c56abb4864f01b4f8e3c854e4bb4c7baf1d3f6d652, got sha256:e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855
```

```
> podman system prune -af && tar cvf scratchimg.tar --files-from /dev/null && podman import scratchimg.tar scratchimg
Deleted Images
Total reclaimed space: 0B
Getting image source signatures
Copying blob 84ff92691f90 done
Copying config 2f7343ecb7 done
Writing manifest to image destination
Storing signatures
scratchimg
```

Bisected to https://github.com/containers/podman/commit/0f7d54b0260c1be992ee3b9cee359ef3a9e8bd21.

I'll file an issue about this upstream when I have time.
