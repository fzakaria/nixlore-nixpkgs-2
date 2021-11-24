From: "AkihiroSuda" <AkihiroSuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add 9p virtfs support on Darwin
Date: Wed, 24 Nov 2021 07:36:34 +0000
Message-ID: <122420.c977608019@nixpkgs.nixlore.dev>
In-Reply-To: <122420@nixpkgs.nixlore.dev>
References: <122420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122420#issuecomment-977608019
X-GitHub-Login: AkihiroSuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While we wait on review of v2 -- I'm noticing that the original [Julia patch](https://lists.gnu.org/archive/html/qemu-devel/2018-06/msg04643.html) did do a [modification](https://lists.gnu.org/archive/html/qemu-devel/2018-06/msg04656.html) of `virtfs-proxy-helper`, which was removed when @mroi rebased to current. How important is that work from a performance perspective? Should that -- or some revision of the proof-of-concept above -- be considered for v3, assuming it'll need to be resubmitted again anyway?


virtfs-proxy-helper does not seem to have any performance benefit: https://github.com/qemu/qemu/blob/v6.2.0-rc1/docs/tools/virtfs-proxy-helper.rst

> Pass-through security model in QEMU 9p server needs root privilege to do few file operations (like chown, chmod to any mode/uid:gid). There are two issues in pass-through security model:
>
> * TOCTTOU vulnerability: Following symbolic links in the server could provide access to files beyond 9p export path.
> * Running QEMU with root privilege could be a security issue.
>
> To overcome above issues, following approach is used: A new filesystem type 'proxy' is introduced. Proxy FS uses chroot + socket combination for securing the vulnerability known with following symbolic links. Intention of adding a new filesystem type is to allow qemu to run in non-root mode, but doing privileged operations using socket IO.
>
>Proxy helper (a stand alone binary part of qemu) is invoked with root privileges. Proxy helper chroots into 9p export path and creates a socket pair or a named socket based on the command line parameter. QEMU and proxy helper communicate using this socket. QEMU proxy fs driver sends filesystem request to proxy helper and receives the response from it.
>
>The proxy helper is designed so that it can drop root privileges except for the capabilities needed for doing filesystem operations.

And this is `currently not considered to be production grade` according to https://wiki.qemu.org/Documentation/9psetup .

For Lima, I'm unlikely going to use `virtfs-proxy-helper`, so the patch for `virtfs-proxy-helper` can be another Merge Request from my perspective.
